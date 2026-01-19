#include 'PROTHEUS.CH'
#include 'FWMVCDEF.CH'
#Include 'TBICONN.CH'
#include 'AP5MAIL.CH'
#Include 'UPDSPEED.CH'

User Function UPDSL( nOpcAuto As Numeric , aSLBSParam As Array )
	Default nOpcAuto  := 0
	Default aSLBSParam := {}
	U_UPDSLWIZ(aSLBSParam)
Return

User Function UPDSLWIZ( aSLBSParam as Array )
	Private oStepWiz	As object
	Private o1stPage	As Object
	Private o2ndPage	As Object
	Private o3thPage	As Object
	Private o4thPage	As Object
	Private o5thPage	As Object
	Private o6thPage	As Object
	Private o7thPage	As Object
	Private lSLBSAuto	As Logical
	Private aSay      := {}
	Private aButton   := {}
	Private aMarcadas := {}
	Private lOk       := .F.
	Private oMainWnd  := NIL
	Private oProcess  := NIL
	Private oTable
	PRivate cTexto := ''


	// Bloco de variáveis utilizado na página 2 / step 2
	Private cCliDe		As Character
	Private cLojaDe		As Character
	Private cCliAte		As Character
	Private cLojaAte	As Character
	Private dDataDe		As Date
	Private dDataAte	As Date
	Private dDtRef		As Date
	Private nValDe		As Numeric
	Private nValAte		As Numeric
	Private cComboFil	As Character
	Private cComboVenc	As Character
	Private cComboConVl	As Character
	Private cSitCob		As Character
	Private aFilial		As Array
	Private cCondCob	As Character
	Private cCodFWP		As Character

	// Bloco de variáveis utilizado na página 3 / step 3
	Private oMrkLayout	As Object
	Private cTrabFWP	As Character

	// Bloco de variáveis utilizado na página 5 / step 5
	Private oMrkTitle
	Private aSLFil        As Array
   	Private cTokenBS 	:= PADR('QsYDFO5ojiPZcaL_Ltd7QKa2g5pB_P7AP3YxLYncNsc',100)
   	Private cLogMail 	:= PADR('isaura@leef.com.br',100)
	Private cX3_USADO   := 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)  //X3_USADO
	if "12.1.027"$ GetRPORelease()
		cX3_USADO := 'x       x       x       x       x       x       x       x       x       x       x       x       x       x       x x     '
	endif	

	//Inicialização das variáveis
	lSLBSAuto	:= !Empty(aSLBSParam)
	oStepWiz := FWWizardControl():New(,{600,850})//Instancia a classe FWWizardControl
	oStepWiz:ActiveUISteps()
	//----------------------
	// Pagina 1
	//----------------------
	o1stPage := oStepWiz:AddStep("1STSTEP",{|Panel| cria_pn1(Panel)}) // Adiciona um Step  - Apresentacao
	o1stPage:SetStepDescription(STR0155) // Inicio
	o1stPage:SetNextTitle(STR0156) // Voltar
	o1stPage:SetNextAction({||.T.}) // Define o bloco ao clicar no botão Próximo
	o1stPage:SetCancelAction({|| .T.}) // Define o bloco ao clicar no botão Cancelar

	//----------------------
	// Pagina 2
	//----------------------
	o2ndPage := oStepWiz:AddStep("2NDSTEP", {|Panel| cria_pn2(Panel)}) // Adiciona Step da Escolha de Emrpesa/Filial
	o2ndPage:SetStepDescription(STR0162)  // Grupo de Empre e Filiais
	o2ndPage:SetNextTitle(STR0156) // Proximo
	o2ndPage:SetPrevTitle(STR0157) // Voltar
	o2ndPage:SetNextAction({|Panel|Valid_PG2(Panel)})
	o2ndPage:SetCancelAction({|| .T.})
	o2ndPage:SetPrevAction({|| .T.}) //Define o bloco ao clicar no botão Voltar



	//----------------------
	// Pagina 3
	//----------------------
	o3thPage := oStepWiz:AddStep("3RDSTEP", {|Panel|cria_pn3(Panel)})
	o3thPage:SetStepDescription("Tabelas,índices e Parâmetros")
	o3thPage:SetNextTitle(STR0156) // Proximo
	o3thPage:SetPrevTitle(STR0157)  //Voltar
	o3thPage:SetNextAction({|Panel|Valid_PG3(Panel)})
	o3thPage:SetPrevAction({|| BackToPg2()})
	o3thPage:SetCancelAction({|| BtnCancel()})


		//----------------------
		// Pagina 4
		//----------------------
		o4thPage := oStepWiz:AddStep("4THSTEP", {|Panel|cria_pn4(Panel)})
		o4thPage:SetStepDescription("Cobrança Online Xml ")
		o4thPage:SetNextTitle(STR0156)
		o4thPage:SetPrevTitle(STR0157)
		o4thPage:SetNextAction({|| Valid_PG4()})
		o4thPage:SetCancelAction({|| BtnCancel()})
	    o3thPage:SetPrevAction({|| BackToPg3()})

		//----------------------
		// Pagina 4
		//----------------------
		o5thPage := oStepWiz:AddStep("5THSTEP", {|Panel|cria_pn5(Panel)})
		o5thPage:SetStepDescription("Finalização")
		o5thPage:SetNextTitle(STR0156)
		o5thPage:SetPrevTitle(STR0157)
		o5thPage:SetNextAction({|| Valid_FIM()})
		o5thPage:SetCancelAction({|| BtnCancel()})
		o5thPage:SetPrevWhen({||.F.})
		o5thPage:SetCancelWhen({||.F.})

		oStepWiz:Activate()
     	// oStepWiz:Destroy()

Return

//--------------------------------------------------------------------
// Início dos blocos de construçãos das páginas de cada step
//--------------------------------------------------------------------

Static Function cria_pn1( oPanel As Object )
	Local oFont As Object
	oFont := TFont():New(,,-25,.T.,.T.,,,,,)
	TSay():New(10,15,{|| STR0149},oPanel,,oFont,,,,.T.,CLR_BLUE,)// 'Envio de Cartas de Cobrança'
	TSay():New(35,15,{|| STR0150},oPanel,,,,,,.T.,CLR_BLUE,) 	// 'Clique em "Próximo" para:'
	TSay():New(45,15,{|| STR0151},oPanel,,,,,,.T.,CLR_BLUE,) 	// '- Definir os parâmetros da rotina;'
	TSay():New(55,15,{|| STR0152},oPanel,,,,,,.T.,CLR_BLUE,) 	// '- Selecionar layouts de Cartas de Cobrança;'
	TSay():New(65,15,{|| STR0153},oPanel,,,,,,.T.,CLR_BLUE,) 	// '- Selecionar clientes para evnio;'
	TSay():New(75,15,{|| STR0154},oPanel,,,,,,.T.,CLR_BLUE,) 	// '- Selecionar títulos para envio;'
    TSay():New(85,15,{|| "Environment........: " + GetEnvServer()},oPanel,,,,,,.T.,CLR_BLUE,)   
    TSay():New(95,15,{|| "Versão/RPORelease..: " + GetRPORelease()},oPanel,,,,,,.T.,CLR_BLUE,)
//leef+BS	  oTBitmap1 := TBitmap():New(90,80,304,86,"SL_BS.png",,.T.,oPanel, {||Alert("Leef Tecnologia de Negócios")},,.F.,.T.,,"",.T.,,.T.,,.F.)
//Leef-Branco oTBitmap1 := TBitmap():New(60,80,250,176,"Leeflogobr.png",,.T.,oPanel, {||Alert("Leef Tecnologia de Negócios")},,.F.,.T.,,"",.T.,,.T.,,.F.)

    oTBitmap1 := TBitmap():New(70,80,230,162,"Leeflogobr.png",,.T.,oPanel, {||Alert("Leef Tecnologia de Negócios")},,.F.,.T.,,"",.T.,,.T.,,.F.)
    //oTBitmap1 := TBitmap():New(100,80,304,86,"SL_BS.png",,.T.,oPanel, {||Alert("Leef Tecnologia de Negócios")},,.F.,.T.,,"",.T.,,.T.,,.F.)

Return

Static Function cria_pn2( oPanel As Object )
	Local aStruct		As Array
	Local cQuery		As Character
	Local aColumns		As Array
	Local nX			As Numeric
	Local cTmpFWPFil	As Character
	Local aSeek			As Array
	Local cArqInd		As Character
	Local cChave		As Character
	Local aFields := {}
	cQuery		:= ''
	aColumns	:= {}
	nX			:= 0
	cTmpFWPFil	:= ''
	aSeek		:= {}
	cArqInd		:= ''
	cChave		:= ''
	oFont := TFont():New(,,-20,.T.,.T.,,,,,)
	TSay():New(20,15,{|| "Aguarde... lendo empresas e filiais"},oPanel,,oFont,,,,.T.,CLR_BLUE,)// 'Envio de Cartas de Cobrança'
	If !MyOpenSm0(.F.)
		Return aRet
	EndIf
	RpcSetType( 3 )
	RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )
	aStruct		:= SM0->(DbStruct()) // Carrego a estrutura da tabela de carta de cobrança
	// SM0->M0_CODIGO, SM0->M0_CODFIL, SM0->M0_FILIAL
	aAdd(aStruct, {'M0_OK','C',1,0}) // Adiciono o campo de marca
	aAdd(aStruct, {'M0_REGIS','N',8,0}) // Adiciono o campo de marca
	aFields := aStruct
	cTrabFWP := GetNextAlias()
	If oTable <> Nil
		oTable:Delete()
		oTable := Nil
	Endif
	oTable := FWTemporaryTable():New(cTrabFWP, /*aFields*/)
	oTable:SetFields(aFields)
	oTable:AddIndex("01", {"M0_FILIAL"} )
	oTable:Create()
	Sleep(1000)
	aSalvSM0 := SM0->( GetArea() )
	dbSelectArea( "SM0" )
	dbSetOrder( 1 )
	dbGoTop()
	While !SM0->( EOF() )
		dbSelectArea( cTrabFwp )
		RecLock(cTrabFWP,.T.)
		(cTrabFwp)->M0_CODIGO := SM0->M0_CODIGO
		(cTrabFwp)->M0_CODFIL := SM0->M0_CODFIL
		(cTrabFwp)->M0_FILIAL := SM0->M0_FILIAL
		(cTrabFwp)->M0_REGIS  := SM0->(Recno())
		MSUNLOCK()
		SM0->(dbSkip())
	End
	RestArea( aSalvSM0 )
	For nX := 1 To Len(aStruct)
		If	aStruct[nX][1] $ 'M0_CODIGO|M0_CODFIL|M0_FILIAL'
			AAdd(aColumns,FWBrwColumn():New())
			aColumns[Len(aColumns)]:SetData( &('{||'+aStruct[nX][1]+'}') )
			aColumns[Len(aColumns)]:SetTitle(Substr(aStruct[nX][1],4,10))
			aColumns[Len(aColumns)]:SetSize(aStruct[nX][3])
			aColumns[Len(aColumns)]:SetDecimal(aStruct[nX][4])
		EndIf
	Next nX
	AAdd(aSeek,{STR0060,{{"M0_FILIAL","C",41,0,"",""}},1})
	oMrkLayout:= FWMarkBrowse():New()
	oMrkLayout:oBrowse:SetEditCell(.T.)
	oMrkLayout:SetFieldMark("M0_OK")
	oMrkLayout:SetOwner(oPanel)
	oMrkLayout:SetAlias(cTrabFWP)
	oMrkLayout:SetAllMark({|| SetMrkAll(1) })
	oMrkLayout:bAfterMark := {|| oMrkLayout:Refresh()}
	oMrkLayout:SetValid({|| MrkValid()})
	oMrkLayout:SetDescription('')
	oMrkLayout:SetColumns(aColumns)
	oMrkLayout:SetSeek(.T.,aSeek)
	oMrkLayout:Activate()
Return


Static Function Valid_PG2(oPanel As Object) As Logical
	Local lLoop			As Logical
	(cTrabFWP)->(dbGoTop())
	While !(cTrabFWP)->(Eof())
		If !Empty((cTrabFWP)->M0_OK)
			lLoop := .T.
			Exit
		EndIf
		(cTrabFWP)->(dbSkip())
	EndDo
	If !lLoop
		MsgAlert("Necessário marcar uma filial","Empresa/Filial")
		Return .F.
	Endif
	(cTrabFWP)->(dbGoTop())
	aSLFil:={}
	While !(cTrabFWP)->(Eof())
		If (cTrabFWP)->M0_OK == oMrkLayout:cMark
			aadd(aSLFil,(cTrabFWP)->M0_REGIS)
		endif
		(cTrabFWP)->(dbSkip())
	EndDo
return .T.


Static Function cria_pn3( oPanel As Object )
	Local cQuery		As Character
	Local aColumns		As Array
	Local nX			As Numeric
	Local cTmpFWPFil	As Character
	Local aSeek			As Array
	Local cArqInd		As Character
	Local cChave		As Character
	Local oFont As Object
	cQuery		:= ''
	aColumns	:= {}
	nX			:= 0
	cTmpFWPFil	:= ''
	aSeek		:= {}
	cArqInd		:= ''
	cChave		:= ''
	oFont := TFont():New(,,-20,.T.,.T.,,,,,)
	TSay():New(20,20,{||PADR("Conta com a Boleto Simples",120)},oPanel,,oFont,,,,.T.,CLR_BLUE,) // 'Envio de Cartas de Cobrança'
	oSay1      := TSay():New( 032,020,{||"E-mail  :"},oPanel,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,020,007)
	oSay2      := TSay():New( 042,020,{||"Token"},oPanel,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,020,007)
	oGet1      := TGet():New( 032,044,{|u| If(PCount()>0,cLogMail:=u,cLogMail)},oPanel,280,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cLogMail",,)
	oGet2      := TGet():New( 042,044,{|u| If(PCount()>0,cTokenBS:=u,cTokenBS)},oPanel,280,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cTokenBS",,)
Return .T.

Static Function Valid_PG3(oPanel as Object) As Logical
return .T. 


Static Function cria_pn4( oPanel As Object )
	// Local aAreaFWP		As Array
	Local nLx           := 0
	Private aArqUpd   	:= {}
	oFont := TFont():New(,,-18,.T.,.T.,,,,,)
	TSay():New(20,15,{|| "Aguarde Criando Tabelas/Campos/Parametros"},oPanel,,oFont,,,,.T.,CLR_BLUE,)// 'Envio de Cartas de Cobrança'
	IF len(aSLFil) > 0
		For nLx:=1 to len(aSLFil)
			SLRegF(aSLFil[nLx],oPanel)
		Next nLx
	ENDIF   
	If !(MyOpenSm0(.F.) )
		MsgStop( STR0013 + STR0014 ) //"Atualização da empresa "###" não efetuada."
		Return(.F.)
	EndIf
	RpcSetType( 3 )
	RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )
Return .T.

Static Function Valid_PG4(oPanel as Object) As Logical
return .T. 


Static Function cria_pn5( oPanel As Object )
	Local oFont		As Object
	oFont := TFont():New(,,-18,.T.,.T.,,,,,)
	TSay():New(20,15,{|| "Log da operação - Finalizada."},oPanel,,oFont,,,,.T.,CLR_BLUE,)// 'Envio de Cartas de Cobrança'
	cTexto := LeLog()
	@ 35, 5 Get oMemo Var cTexto Memo Size 400, 145 Of oPanel Pixel
	oMemo:bRClicked := { || AllwaysTrue() }
	oMemo:oFont     := oFont
Return

static function Valid_FIM
  if cTrabFWP <> NIL
  	Alert("Tem area cTrabFWP -> " + cTrabFWP) 
     DbSelectArea(cTrabFWP)
  endif	 
return .T.

//---------------------------------------------------------------------------------
// Início dos blocos de ação das páginas de cada step para o botão "Voltar"
//---------------------------------------------------------------------------------

Static Function BackToPg2() As Logical
Return .T.

Static Function BackToPg3() As Logical
Return .T.



Static Function BtnCancel() As Logical
	Local lRet As Logical
	lRet := MsgYesNo(STR0045,STR0011)
Return lRet


Static Function MrkValid() As Logical
/*
	Local aAreaFWP	As Array
	aAreaFWP	:= (cTrabFWP)->(GetArea())
	(cTrabFWP)->(dbGoTop())
	While !(cTrabFWP)->(Eof())
		(cTrabFWP)->M0_OK := ''
		(cTrabFWP)->(dbSkip())
	EndDo
	RestArea(aAreaFWP)
*/	
Return .T.

Static Function SetMrkAll( nTrab As Numeric )
	Local aArea		As Array
	Local cMarca	As Character
	Default nTrab := 2 // Cliente
	aArea	:= {}
	cMarca	:= ''
Return

Static Function MyOpenSM0(lShared)
	Local lOpen := .F.
	Local nLoop := 0
	For nLoop := 1 To 20
		OpenSm0()
		If !Empty( Select( "SM0" ) )
			lOpen := .T.
			//dbSetIndex("SIGAMAT.IND")
			Exit
		EndIf
		Sleep( 500 )
	Next nLoop
	If !lOpen
		MsgStop("Não foi possível a abertura da tabela " + IIf( lShared, "de empresas (SM0)", "de empresas (SM0) de forma exclusiva."), "ATENÇÃO" )
	EndIf
Return lOpen


Static Function SLRegF(nRegSmo,oPanel as Object)
	Local nX := 0
	If !( lOpen := MyOpenSm0(.F.) )
		MsgStop( STR0013 + STR0014 ) //"Atualização da empresa "###" não efetuada."
		Return(.F.)
	EndIf
	RpcSetType( 3 )
	RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )
	SM0->( dbGoTo( nRegSmo ) )
	lMsFinalAuto := .F.
	lMsHelpAuto  := .F.
	AutoGrLog( Replicate( "-", 128 ) )
	AutoGrLog( Replicate( " ", 128 ) )
	AutoGrLog( STR0032 ) //"LOG DA ATUALIZAÇÃO DOS DICIONÁRIOS"
	AutoGrLog( Replicate( " ", 128 ) )
	AutoGrLog( Replicate( "-", 128 ) )
	AutoGrLog( " " )
	AutoGrLog( STR0033 ) //" Dados Ambiente"
	AutoGrLog( " --------------------" )
	AutoGrLog( STR0034 + cEmpAnt + "/" + cFilAnt ) //" Empresa / Filial...: "
	AutoGrLog( STR0035 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_NOMECOM", cEmpAnt + cFilAnt, 1, "" ) ) ) ) //" Nome Empresa.......: "
	AutoGrLog( STR0036 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_FILIAL" , cEmpAnt + cFilAnt, 1, "" ) ) ) ) //" Nome Filial........: "
	AutoGrLog( STR0037 + DtoC( dDataBase ) ) //" DataBase...........: "
	AutoGrLog( STR0038 + DtoC( Date() )  + " / " + Time() ) //" Data / Hora Ínicio.: "
	AutoGrLog( STR0039 + GetEnvServer()  ) //" Environment........: "
	AutoGrLog( STR0040 + GetSrvProfString( "StartPath", "" ) ) //" StartPath..........: "
	AutoGrLog( STR0041 + GetSrvProfString( "RootPath" , "" ) ) //" RootPath...........: "
	AutoGrLog( STR0042 + GetVersao(.T.) ) //" Versão.............: "
	AutoGrLog( STR0043 + __cUserId + " " +  cUserName )
	AutoGrLog( STR0044 + GetComputerName() ) //" Computer Name......: "
	aInfo   := GetUserInfo()
	If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
		AutoGrLog( " " )
		AutoGrLog( STR0045 ) //" Dados Thread"
		AutoGrLog( " --------------------" )
		AutoGrLog( STR0046 + aInfo[nPos][1] ) //" Usuário da Rede....: "
		AutoGrLog( STR0047 + aInfo[nPos][2] ) //" Estação............: "
		AutoGrLog( STR0048 + aInfo[nPos][5] ) //" Programa Inicial...: "
		AutoGrLog( STR0039 + aInfo[nPos][6] ) //" Environment........: "
		AutoGrLog( STR0049 + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), "" ), Chr( 10 ), "" ) ) ) //" Conexão............: "
	EndIf
	AutoGrLog( Replicate( "-", 128 ) )
	AutoGrLog( " " )
	AutoGrLog( Replicate( "-", 128 ) )
	AutoGrLog( STR0015 + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF ) //"Empresa : "
	oFont := TFont():New(,,-14,.T.,.T.,,,,,)
	TSay():New(34,15,{|| Space(200) },oPanel,,oFont,,,,.T.,CLR_BLUE,)// 'Envio de Cartas de Cobrança'
	TSay():New(34,15,{|| STR0016 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." },oPanel,,oFont,,,,.T.,CLR_BLUE,)// 'Envio de Cartas de Cobrança'
	FSAtuSX2(oPanel)
	FSAtuSX3(oPanel)
	TSay():New(44,15,{|| Space(200) },oPanel,,oFont,,,,.T.,CLR_BLUE,)// 'Envio de Cartas de Cobrança'
	TSay():New(44,15,{|| STR0017 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." },oPanel,,oFont,,,,.T.,CLR_BLUE,)// 'Envio de Cartas de Cobrança'
	FSAtuSIX(oPanel)
	TSay():New(54,15,{|| Space(200) },oPanel,,oFont,,,,.T.,CLR_BLUE,)// 'Envio de Cartas de Cobrança'
	TSay():New(54,15,{|| STR0018 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." },oPanel,,oFont,,,,.T.,CLR_BLUE,)// 'Envio de Cartas de Cobrança'
	__SetX31Mode( .F. )
	For nX := 1 To Len( aArqUpd )
		If TcInternal( 89 ) == "CLOB_SUPPORTED"
			If ( ( aArqUpd[nX] >= "NQ " .AND. aArqUpd[nX] <= "NZZ" ) .OR. ( aArqUpd[nX] >= "O0 " .AND. aArqUpd[nX] <= "NZZ" ) ) .AND. !aArqUpd[nX] $ "NQD,NQF,NQP,NQT"
				TcInternal( 25, "CLOB" )
			EndIf
		EndIf
		If Select( aArqUpd[nX] ) > 0
			dbSelectArea( aArqUpd[nX] )
			dbCloseArea()
		EndIf
		X31UpdTable( aArqUpd[nX] )
		If __GetX31Error()
			Alert( __GetX31Trace() )
			MsgStop( STR0020 + aArqUpd[nX] + STR0021, STR0022 ) //"Ocorreu um erro desconhecido durante a atualização da tabela : "###". Verifique a integridade do dicionário e da tabela."###"ATENÇÃO"
			AutoGrLog( STR0023 + aArqUpd[nX] ) //"Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : "
		EndIf
		If TcInternal( 89 ) == "CLOB_SUPPORTED"
			TcInternal( 25, "OFF" )
		EndIf
	Next nX
	TSay():New(64,15,{|| Space(200) },oPanel,,oFont,,,,.T.,CLR_BLUE,)// 'Envio de Cartas de Cobrança'
	TSay():New(64,15,{|| STR0024 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." },oPanel,,oFont,,,,.T.,CLR_BLUE,)// 'Envio de Cartas de Cobrança'
	FSAtuSX6(oPanel)
	TSay():New(74,15,{|| Space(200) },oPanel,,oFont,,,,.T.,CLR_BLUE,)// 'Envio de Cartas de Cobrança'
	TSay():New(74,15,{|| STR0027 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." },oPanel,,oFont,,,,.T.,CLR_BLUE,)// 'Envio de Cartas de Cobrança'
	FSAtuSXB(oPanel)
	TSay():New(84,15,{|| Space(200) },oPanel,,oFont,,,,.T.,CLR_BLUE,)// 'Envio de Cartas de Cobrança'
	TSay():New(84,15,{|| STR0028 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." },oPanel,,oFont,,,,.T.,CLR_BLUE,)// 'Envio de Cartas de Cobrança'
	DbSelectArea("SM0")
	SM0->( dbGoTo( nRegSmo ) )
	FSAtuSX5(oPanel)
	InsereYA0(oPanel)
	InsereYA3(oPanel)
	InsereY4(oPanel)
	InsereY5(oPanel)
	AutoGrLog( Replicate( "-", 128 ) )
	AutoGrLog( STR0050 + DtoC( Date() ) + " / " + Time() ) //" Data / Hora Final.: "
	AutoGrLog( Replicate( "-", 128 ) )
	TSay():New(154,15,{|| Space(200) },oPanel,,oFont,,,,.T.,CLR_BLUE,)// 'Envio de Cartas de Cobrança'
	TSay():New(154,15,{|| "CRIACAO FINALIZADA !" },oPanel,,oFont,,,,.T.,CLR_BLUE,)// 'Envio de Cartas de Cobrança'
Return


//--------------------------------------------------------------------
//# Função de processamento da gravação da tabela YA3 - Headers das TECHFI
//--------------------------------------------------------------------
Static Function InsereYA3(oPanel as Object)
	Local aItens   := {}
	Local nI       := 0
	Local nJ       := 0
	Local aAlias    := GetArea()
	Local cCodF    := PadR( AllTrim(SM0->M0_CODFIL), FWSizeFilial()  )
	Local _nReg     := SM0->(recno())
	AutoGrLog( "Inicio do Insert na YA3" + CRLF )
	AutoGrLog( "NOVO INSERT YA3  -   Inicio do Insert na YA3 " + "cCodf= " + cCodf + "." + CRLF )
	aEstrut := { "YA3_FILIAL", "YA3_TECHFI", "YA3_KEY", "YA3_VALUE"}
	DbSelectArea( "SM0" )
	DbSetOrder(1)
	DbSeek(SM0->M0_CODIGO)
	nSize := FWSizeFilial()
	While !EOF()
		cCodF    := PadR( AllTrim(SM0->M0_CODFIL), nSize )
		aAdd(aItens, {cCodF   , '000001'    , 'Content-Type'  , 'application/json'})
		aAdd(aItens, {cCodF   , '000001'    , 'Authorization' , 'Bearer %SLTOKEN%'})
		aAdd(aItens, {cCodF   , '000001'    , 'User-Agent'    , 'SPEEDLEEF ('+ALLTRIM(cLogMail)+')'})
		DbSkip()
	EndDo
	SM0->(Dbgoto(_nReg))
	If AliasInDic("YA3")
		dbSelectArea("YA3")
		dbSetOrder(1)
		For nI := 1 To Len( aItens )
			If !YA3->(dbSeek(aItens[nI][1] + aItens[nI][2] + aItens[nI][3]))
				RecLock( "YA3", .T. )
				For nJ := 1 To Len( aItens[nI] )
					If FieldPos( aEstrut[nJ] ) > 0
						FieldPut( FieldPos( aEstrut[nJ] ), aItens[nI][nJ] )
					EndIf
				Next nJ
				MsUnLock()
			EndIf
		Next nI
	else
		AutoGrLog( CRLF + "NAO Acho a YA3 No dicionario  -  "+aItens[nI][1] +' '+ aItens[nI][2] +' '+ aItens[nI][3] +' '+  aItens[nI][4] + CRLF + Replicate( "-", 128 ) + CRLF )
	EndIf
	AutoGrLog( CRLF + "Final do Insert na YA3" + CRLF + Replicate( "-", 128 ) + CRLF )
	restarea(aAlias)
Return

//--------------------------------------------------------------------
//# Função de processamento da gravação da tabela YA0 - Conexao SPEED
//--------------------------------------------------------------------
Static Function InsereYA0(oPanel as object)
	Local aItens   := {}
	Local nI       := 0
	Local nJ       := 0
	Local aAlias    := GetArea()
	Local cCodF    := PadR( AllTrim(SM0->M0_CODFIL), FWSizeFilial() )
	Local _nReg     := SM0->(recno())
	AutoGrLog( "Inicio do Insert na YA0  cCodf =" + cCodf + ". " + CRLF )
	aEstrut := { "YA0_FILIAL", "YA0_FUNCAO", "YA0_CNPJ", "YA0_FOLDER"     , "YA0_TYPE"                           , "YA0_HASH"                                    , "YA0_URL"                                                       , "YA0_URLHML"                                 , "YA0_TECHFI","YA0_GRUPO"}
	nSize := FWSizeFilial()
	restarea(aAlias)
	DbSelectArea( "SM0" )
	DbSetOrder(1)
	DbGotop()
	While !(SM0->(EOF()))
		cCodF    := PadR( AllTrim(SM0->M0_CODFIL), nSize)
		aAdd(aItens, {cCodF   , 'CONEX'     , SM0->M0_CGC, ''              , 'application/json'                  ,                 ''                            , 'https://boletosimples.com.br/api/v1/'                         ,'https://sandbox.boletosimples.com.br/api/v1/' , '000001'    ,'' })
		aAdd(aItens, {cCodF   , 'BOLETO'    , SM0->M0_CGC, 'bank_billet'   , 'application/json'                  ,                 ''                            , 'bank_billets'                                                 ,                 ''                            , '000001'    ,'' })
		aAdd(aItens, {cCodF   , 'REMESSA'   , SM0->M0_CGC, 'remittance'    , 'application/json'                  ,                 ''                            , 'remittances'                                                  ,                 ''                            , '000001'    ,'' })
		aAdd(aItens, {cCodF   , 'IDBOLETO'  , SM0->M0_CGC, 'bank_billet'   , 'application/json'                  ,                 ''                            , 'bank_billets/'                                                ,                 ''                            , '000001'    ,'' })
		aAdd(aItens, {cCodF   , 'BOLETONR'  , SM0->M0_CGC, 'bank_billet'   , 'application/json'                  ,                 ''                            , 'bank_billets?our_number='                                     ,                 ''                            , '000001'    ,'' })
		aAdd(aItens, {cCodF   , 'CANBOLETO' , SM0->M0_CGC, 'CanBol\'       , 'application/json'                  ,                 ''                            , 'bank_billets/%ID%/cancel'                                     ,                 ''                            , '000001'    ,'' })
		aAdd(aItens, {cCodF   , 'DELBOLETO' , SM0->M0_CGC, 'DelBol\'       , 'application/json'                  ,                 ''                            , 'bank_billets/cancel_all'                                      ,                 ''                            , '000001'    ,'' })
		SM0->(DbSkip())
	EndDo
	SM0->(Dbgoto(_nReg))
	If AliasInDic("YA0")
		dbSelectArea("YA0")
		dbSetOrder(2)
		For nI := 1 To Len( aItens )
			If !YA0->(dbSeek(aItens[nI][1] + aItens[nI][9] + PadR(aItens[nI][2], TamSX3("YA0_FUNCAO")[01])))
				RecLock( "YA0", .T. )
				For nJ := 1 To Len( aItens[nI] )
					If FieldPos( aEstrut[nJ] ) > 0
						FieldPut( FieldPos( aEstrut[nJ] ), aItens[nI][nJ] )
					EndIf
				Next nJ
				MsUnLock()
			EndIf
		Next nI
	EndIf
	AutoGrLog( CRLF + "Final do Insert na YA0" + CRLF + Replicate( "-", 128 ) + CRLF )
	restarea(aAlias)
Return


//--------------------------------------------------------------------
//# Função de processamento da gravação da tabela YA4 - metodos e funcoes 
//--------------------------------------------------------------------
Static Function InsereY4(oPanel as object)
	Local aItens   := {}
	Local nI       := 0
	Local nJ       := 0
	Local aAlias    := GetArea()
	Local _nReg     := SM0->(recno())
	Local cCodF    := PadR( AllTrim(SM0->M0_CODFIL), FWSizeFilial() )
	AutoGrLog( "Inicio do Insert na YA4 com cCodf = " + cCodF+ " ." +CRLF )
	aEstrut := {"YA4_FILIAL", "YA4_TECHFI","YA4_METOD","YA4_FUNTEC","YA4_PARAM","YA4_ORIGEN","YA4_DADOS","YA4_TIPOT","YA4_FOLDER"}
	DbSelectArea( "SM0" )
	DbSetOrder(1)
	DbSeek(SM0->M0_CODIGO)
	nSize:=FWSizeFilial()
	While !EOF()
		cCodF    := PadR( AllTrim(SM0->M0_CODFIL), nSize )
		aAdd(aItens, {cCodF   ,'000001','POST','bank_billets','our_number'				,'SPEEDLEEF','[ 3][ 1]',"ENV","bank_billet"})
		aAdd(aItens, {cCodF   ,'000001','POST','bank_billets','amount'					,'SPEEDLEEF','[ 3][ 2]',"ENV","bank_billet"})
		aAdd(aItens, {cCodF   ,'000001','POST','bank_billets','expire_at'				,'SPEEDLEEF','[ 3][ 5]',"ENV","bank_billet"})
		aAdd(aItens, {cCodF   ,'000001','POST','bank_billets','customer_person_name'	,'SPEEDLEEF','[ 1][ 2]',"ENV","bank_billet"})
		aAdd(aItens, {cCodF   ,'000001','POST','bank_billets','customer_cnpj_cpf'		,'SPEEDLEEF','[ 1][ 1]',"ENV","bank_billet"})
		aAdd(aItens, {cCodF   ,'000001','POST','bank_billets','customer_zipcode'		,'SPEEDLEEF','[ 1][ 6]',"ENV","bank_billet"})
		aAdd(aItens, {cCodF   ,'000001','POST','bank_billets','customer_email'	   		,'SPEEDLEEF','[ 1][11]',"ENV","bank_billet"})
		aAdd(aItens, {cCodF   ,'000001','POST','bank_billets','customer_address'		,'SPEEDLEEF','[ 1][ 3]',"ENV","bank_billet"})
		aAdd(aItens, {cCodF   ,'000001','POST','bank_billets','customer_city_name'		,'SPEEDLEEF','[ 1][ 7]',"ENV","bank_billet"})
		aAdd(aItens, {cCodF   ,'000001','POST','bank_billets','customer_state'			,'SPEEDLEEF','[ 1][10]',"ENV","bank_billet"})
		aAdd(aItens, {cCodF   ,'000001','POST','bank_billets','customer_neighborhood'	,'SPEEDLEEF','[ 1][ 5]',"ENV","bank_billet"})
		aAdd(aItens, {cCodF   ,'000001','POST','bank_billets','document_date'			,'SPEEDLEEF','[ 3][ 4]',"ENV","bank_billet"})
		aAdd(aItens, {cCodF   ,'000001','POST','bank_billets','document_number'			,'SPEEDLEEF','[ 3][ 3]',"ENV","bank_billet"})
		aAdd(aItens, {cCodF   ,'000001','POST','bank_billets','control_number'        	,'SPEEDLEEF','[ 3][ 9]',"ENV","bank_billet"})
		aAdd(aItens, {cCodF   ,'000001','PUT','bank_billets','expire_at'			    ,'SPEEDLEEF',"transform(DTOS(cGetVen),'@R 9999-99-99')","ENV","bank_billet"})

		DbSkip()
	EndDo
	SM0->(Dbgoto(_nReg))
	If AliasInDic("YA4")
		dbSelectArea("YA4")
		dbSetOrder(1)
		For nI := 1 To Len( aItens )
			If !YA4->(dbSeek(aItens[nI][1] + aItens[nI][2] + PadR(aItens[nI][3], TamSX3("YA4_METOD")[01])+ PadR(aItens[nI][4], TamSX3("YA4_FUNTEC")[01])+ PadR(aItens[nI][5], TamSX3("YA4_PARAM")[01])))
				RecLock( "YA4", .T. )
				For nJ := 1 To Len( aItens[nI] )
					If FieldPos( aEstrut[nJ] ) > 0
						FieldPut( FieldPos( aEstrut[nJ] ), aItens[nI][nJ] )
					EndIf
				Next nJ
				MsUnLock()
			EndIf
		Next nI
	EndIf
	AutoGrLog( CRLF + "Final do Insert na YA4" + CRLF + Replicate( "-", 128 ) + CRLF )
	restarea(aAlias)
Return

Static Function InsereY5(oPanel as object)
	Local aItens   := {}
	Local nI       := 0
	Local nJ       := 0
	Local aAlias    := GetArea()
	Local _nReg     := SM0->(recno())
	Local cCodF    := PadR( AllTrim(SM0->M0_CODFIL), FWSizeFilial() )
	AutoGrLog( "Inicio do Insert na YA5 - " + "cCdof = " + cCodf +  ". "  + CRLF )
	aEstrut := { "YA5_FILIAL", "YA5_TECHFI","YA5_NOME","YA5_HASH", "YA5_URL", "YA5_URLHML"}
	DbSelectArea( "SM0" )
	DbSetOrder(1)
	DbSeek(SM0->M0_CODIGO)
	nSize:=FWSizeFilial()
	While !EOF()
		cCodF    := PadR( AllTrim(SM0->M0_CODFIL), nSize )
		aAdd(aItens, {cCodF   ,'000001','BOLETO SIMPLES',Encode64(alltrim(cTokenBS))  , 'https://boletosimples.com.br/api/v1/','https://sandbox.boletosimples.com.br/api/v1/'})
		DbSkip()
	EndDo
	SM0->(Dbgoto(_nReg))
	If AliasInDic("YA5")
		dbSelectArea("YA5")
		dbSetOrder(1)
		For nI := 1 To Len( aItens )
			If !YA5->(dbSeek(aItens[nI][1] + aItens[nI][2] ))
				RecLock( "YA5", .T. )
				For nJ := 1 To Len( aItens[nI] )
					If FieldPos( aEstrut[nJ] ) > 0
						FieldPut( FieldPos( aEstrut[nJ] ), aItens[nI][nJ] )
					EndIf
				Next nJ
				MsUnLock()
			EndIf
		Next nI
	EndIf
	AutoGrLog( CRLF + "Final do Insert na YA5" + CRLF + Replicate( "-", 128 ) + CRLF )
	restarea(aAlias)
Return

Static Function FSAtuSX2(oPanel as Object)
	Local aEstrut   := {}
	Local aSX2      := {}
	Local cAlias    := ""
	Local cCpoUpd   := "X2_ROTINA /X2_UNICO  /X2_DISPLAY/X2_SYSOBJ /X2_USROBJ /X2_POSLGT /"
	Local cEmpr     := ""
	Local cPath     := ""
	Local nI        := 0
	Local nJ        := 0
	AutoGrLog( STR0055 + " SX2" + CRLF ) //"Ínicio da Atualização"
	aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"   , "X2_NOMESPA", "X2_NOMEENG", "X2_MODO"   , ;
		"X2_TTS"    , "X2_ROTINA" , "X2_PYME"   , "X2_UNICO"  , "X2_DISPLAY", "X2_SYSOBJ" , "X2_USROBJ" , ;
		"X2_POSLGT" , "X2_MODOEMP", "X2_MODOUN" , "X2_MODULO" }
	dbSelectArea( "SX2" )
	SX2->( dbSetOrder( 1 ) )
	SX2->( dbGoTop() )
	cPath := SX2->X2_PATH
	cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
	cEmpr := Substr( SX2->X2_ARQUIVO, 4 )
	//
	// Tabela YA0
	//
	aAdd( aSX2, { ;
		'YA0'                 , ; //X2_CHAVE
	cPath                 , ; //X2_PATH
	'YA0'+cEmpr                , ; //X2_ARQUIVO
	"Conexoes SPEED"                                                         , ; //X2_NOME
	"Conexoes SPEED"                                                         , ; //X2_NOMESPA
	"Conexoes SPEED"                                                         , ; //X2_NOMEENG
	'E'                  , ; //X2_MODO
	''                  , ; //X2_TTS
	''                  , ; //X2_ROTINA
	''                  , ; //X2_PYME
	''                  , ; //X2_UNICO
	''                  , ; //X2_DISPLAY
	''                  , ; //X2_SYSOBJ
	''                  , ; //X2_USROBJ
	''                  , ; //X2_POSLGT
	'E'                  , ; //X2_MODOEMP
	'E'                  , ; //X2_MODOUN
	0                  } ) //X2_MODULO
	//
	// Tabela YA1
	//
	aAdd( aSX2, { ;
		'YA1'                 , ; //X2_CHAVE
	cPath                 , ; //X2_PATH
	'YA1'+cEmpr                , ; //X2_ARQUIVO
	"Boletos SPEED"                                                         , ; //X2_NOME
	"Boletos SPEED"                                                         , ; //X2_NOMESPA
	"Boletos SPEED"                                                         , ; //X2_NOMEENG
	'E'                  , ; //X2_MODO
	''                  , ; //X2_TTS
	''                  , ; //X2_ROTINA
	''                  , ; //X2_PYME
	''                  , ; //X2_UNICO
	''                  , ; //X2_DISPLAY
	''                  , ; //X2_SYSOBJ
	''                  , ; //X2_USROBJ
	''                  , ; //X2_POSLGT
	'E'                  , ; //X2_MODOEMP
	'E'                  , ; //X2_MODOUN
	0                  } ) //X2_MODULO


	//
	// Tabela YA3     - Header de URL das TechFin
	//
	aAdd( aSX2, { ;
		'YA3'                 , ; //X2_CHAVE
	cPath                 , ; //X2_PATH
	'YA3'+cEmpr                , ; //X2_ARQUIVO
	"Headers SPEED"                                                         , ; //X2_NOME
	"Headers SPEED"                                                         , ; //X2_NOMESPA
	"Headers SPEED"                                                         , ; //X2_NOMEENG
	'E'                  , ; //X2_MODO
	''                  , ; //X2_TTS
	''                  , ; //X2_ROTINA
	''                  , ; //X2_PYME
	''                  , ; //X2_UNICO
	''                  , ; //X2_DISPLAY
	''                  , ; //X2_SYSOBJ
	''                  , ; //X2_USROBJ
	''                  , ; //X2_POSLGT
	'E'                  , ; //X2_MODOEMP
	'E'                  , ; //X2_MODOUN
	0                  } ) //X2_MODULO
	//
	// Tabela YA4     - Funcoes e Detalhes das TechFin
	//
	aAdd( aSX2, { ;
		'YA4'                 , ; //X2_CHAVE
	cPath                 , ; //X2_PATH
	'YA4'+cEmpr                , ; //X2_ARQUIVO
	"Funcoes SPEED - TechFin"                                                         , ; //X2_NOME
	"Funcoes SPEED - TechFin"                                                         , ; //X2_NOMESPA
	"Funcoes SPEED - TechFin"                                                         , ; //X2_NOMEENG
	'E'                  , ; //X2_MODO
	''                  , ; //X2_TTS
	''                  , ; //X2_ROTINA
	''                  , ; //X2_PYME
	''                  , ; //X2_UNICO
	''                  , ; //X2_DISPLAY
	''                  , ; //X2_SYSOBJ
	''                  , ; //X2_USROBJ
	''                  , ; //X2_POSLGT
	'E'                  , ; //X2_MODOEMP
	'E'                  , ; //X2_MODOUN
	0                  } ) //X2_MODULO
	//
	// Tabela YA5
	//
	aAdd( aSX2, { ;
		'YA5'                 , ; //X2_CHAVE
	cPath                 , ; //X2_PATH
	'YA5'+cEmpr                , ; //X2_ARQUIVO
	"Cadastros TechFin"                                                         , ; //X2_NOME
	"Cadastros TechFin"                                                         , ; //X2_NOMESPA
	"Cadastros TechFin"                                                         , ; //X2_NOMEENG
	'E'                  , ; //X2_MODO
	''                  , ; //X2_TTS
	''                  , ; //X2_ROTINA
	''                  , ; //X2_PYME
	''                  , ; //X2_UNICO
	''                  , ; //X2_DISPLAY
	''                  , ; //X2_SYSOBJ
	''                  , ; //X2_USROBJ
	''                  , ; //X2_POSLGT
	'E'                  , ; //X2_MODOEMP
	'E'                  , ; //X2_MODOUN
	0                  } ) //X2_MODULO

/*	aAdd( aSX2, { ;
		'YA6'                 , ; //X2_CHAVE
	cPath                 , ; //X2_PATH
	'YA6'+cEmpr                , ; //X2_ARQUIVO
	"Log WebHooks"                                                         , ; //X2_NOME
	"Log WebHooks"                                                         , ; //X2_NOMESPA
	"Log WebHooks"                                                         , ; //X2_NOMEENG
	'E'                  , ; //X2_MODO
	''                  , ; //X2_TTS
	''                  , ; //X2_ROTINA
	''                  , ; //X2_PYME
	''                  , ; //X2_UNICO
	''                  , ; //X2_DISPLAY
	''                  , ; //X2_SYSOBJ
	''                  , ; //X2_USROBJ
	''                  , ; //X2_POSLGT
	'E'                  , ; //X2_MODOEMP
	'E'                  , ; //X2_MODOUN
	0                  } ) //X2_MODULO
*/	


	// oProcess:SetRegua2( Len( aSX2 ) )
	dbSelectArea( "SX2" )
	dbSetOrder( 1 )
	oFont := TFont():New(,,-16,.T.,.T.,,,,,)
	TSay():New(94,15,{|| STR0056 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." },oPanel,,oFont,,,,.T.,CLR_BLUE,)// 'Envio de Cartas de Cobrança'
	For nI := 1 To Len( aSX2 )
		// oProcess:IncRegua2( STR0056 ) //"Atualizando Arquivos (SX2)..."
		If !SX2->( dbSeek( aSX2[nI][1] ) )
			If !( aSX2[nI][1] $ cAlias )
				cAlias += aSX2[nI][1] + "/"
				AutoGrLog( STR0057 + aSX2[nI][1] ) //"Foi incluída a tabela "
			EndIf
			RecLock( "SX2", .T. )
			For nJ := 1 To Len( aSX2[nI] )
				If FieldPos( aEstrut[nJ] ) > 0
					If AllTrim( aEstrut[nJ] ) == "X2_ARQUIVO"
						FieldPut( FieldPos( aEstrut[nJ] ), SubStr( aSX2[nI][nJ], 1, 3 ) + cEmpAnt +  "0" )
					Else
						FieldPut( FieldPos( aEstrut[nJ] ), aSX2[nI][nJ] )
					EndIf
				EndIf
			Next nJ
			MsUnLock()
		Else
			If  !( StrTran( Upper( AllTrim( SX2->X2_UNICO ) ), " ", "" ) == StrTran( Upper( AllTrim( aSX2[nI][12]  ) ), " ", "" ) )
				RecLock( "SX2", .F. )
				SX2->X2_UNICO := aSX2[nI][12]
				MsUnlock()
				If MSFILE( RetSqlName( aSX2[nI][1] ),RetSqlName( aSX2[nI][1] ) + "_UNQ"  )
					TcInternal( 60, RetSqlName( aSX2[nI][1] ) + "|" + RetSqlName( aSX2[nI][1] ) + "_UNQ" )
				EndIf
				AutoGrLog( STR0058 + aSX2[nI][1] ) //"Foi alterada a chave única da tabela "
			EndIf
			RecLock( "SX2", .F. )
			For nJ := 1 To Len( aSX2[nI] )
				If FieldPos( aEstrut[nJ] ) > 0
					If PadR( aEstrut[nJ], 10 ) $ cCpoUpd
						FieldPut( FieldPos( aEstrut[nJ] ), aSX2[nI][nJ] )
					EndIf
				EndIf
			Next nJ
			MsUnLock()
		EndIf
	Next nI
	AutoGrLog( CRLF + STR0060 + " SX2" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"
Return NIL
//--------------------------------------------------------------------
//## Função de processamento da gravação do SX3 - Campos
//--------------------------------------------------------------------
Static Function FSAtuSX3(oPanel as object)
	Local aEstrut   := {}
	Local aSX3      := {}
	Local cAlias    := ""
	Local cAliasAtu := ""
	Local cSeqAtu   := ""
	Local nI        := 0
	Local nJ        := 0
	Local nPosArq   := 0
	Local nPosCpo   := 0
	Local nPosOrd   := 0
	Local nPosSXG   := 0
	Local nPosTam   := 0
	Local nPosVld   := 0
	Local nSeqAtu   := 0
	Local nTamSeek  := Len( SX3->X3_CAMPO )
	AutoGrLog( STR0055 + " SX3" + CRLF ) //"Ínicio da Atualização"
	aEstrut := { { "X3_ARQUIVO", 0 }, { "X3_ORDEM"  , 0 }, { "X3_CAMPO"  , 0 }, { "X3_TIPO"   , 0 }, { "X3_TAMANHO", 0 }, { "X3_DECIMAL", 0 }, { "X3_TITULO" , 0 }, ;
		{ "X3_TITSPA" , 0 }, { "X3_TITENG" , 0 }, { "X3_DESCRIC", 0 }, { "X3_DESCSPA", 0 }, { "X3_DESCENG", 0 }, { "X3_PICTURE", 0 }, { "X3_VALID"  , 0 }, ;
		{ "X3_USADO"  , 0 }, { "X3_RELACAO", 0 }, { "X3_F3"     , 0 }, { "X3_NIVEL"  , 0 }, { "X3_RESERV" , 0 }, { "X3_CHECK"  , 0 }, { "X3_TRIGGER", 0 }, ;
		{ "X3_PROPRI" , 0 }, { "X3_BROWSE" , 0 }, { "X3_VISUAL" , 0 }, { "X3_CONTEXT", 0 }, { "X3_OBRIGAT", 0 }, { "X3_VLDUSER", 0 }, { "X3_CBOX"   , 0 }, ;
		{ "X3_CBOXSPA", 0 }, { "X3_CBOXENG", 0 }, { "X3_PICTVAR", 0 }, { "X3_WHEN"   , 0 }, { "X3_INIBRW" , 0 }, { "X3_GRPSXG" , 0 }, { "X3_FOLDER" , 0 }, ;
		{ "X3_CONDSQL", 0 }, { "X3_CHKSQL" , 0 }, { "X3_IDXSRV" , 0 }, { "X3_ORTOGRA", 0 }, { "X3_TELA"   , 0 }, { "X3_POSLGT" , 0 }, { "X3_IDXFLD" , 0 }, ;
		{ "X3_AGRUP"  , 0 }, { "X3_PYME"   , 0 } }
	aEval( aEstrut, { |x| x[2] := SX3->( FieldPos( x[1] ) ) } )
	//
	// Campos Tabela YA0
	//
	aAdd( aSX3, { ;
		'YA0'                 , ; //X3_ARQUIVO
	'01'                 , ; //X3_ORDEM
	'YA0_FILIAL'               , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	TamSX3("E1_FILIAL")[01]                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Filial"                                                             , ; //X3_TITULO
	"Filial"                   , ; //X3_TITSPA
	"Filial"                   , ; //X3_TITENG
	"Filial do Sistema"                    , ; //X3_DESCRIC
	"Filial do Sistema"                    , ; //X3_DESCSPA
	"Filial do Sistema"                    , ; //X3_DESCENG
	'@!'                 , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	1                   , ; //X3_NIVEL
	Chr(254) + Chr(192) , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                 , ; //X3_PROPRI
	'N'                 , ; //X3_BROWSE
	''                  , ; //X3_VISUAL
	''                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	'033'               , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	''                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	''                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA0'                 , ; //X3_ARQUIVO
	'02'                 , ; //X3_ORDEM
	'YA0_FUNCAO'               , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	10                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Funcao"                                                             , ; //X3_TITULO
	"Funcao"                   , ; //X3_TITSPA
	"Funcao"                   , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO  , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA0'                 , ; //X3_ARQUIVO
	'03'                 , ; //X3_ORDEM
	'YA0_CNPJ'                   , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	14                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"CNPJ"                                                                 , ; //X3_TITULO
	"CNPJ"                       , ; //X3_TITSPA
	"CNPJ"                       , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA0'                 , ; //X3_ARQUIVO
	'04'                 , ; //X3_ORDEM
	'YA0_FOLDER'               , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	250                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Folder"                                                             , ; //X3_TITULO
	"Folder"                   , ; //X3_TITSPA
	"Folder"                   , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA0'                 , ; //X3_ARQUIVO
	'05'                 , ; //X3_ORDEM
	'YA0_TYPE'                   , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	50                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"TYPE"                                                                 , ; //X3_TITULO
	"TYPE"                       , ; //X3_TITSPA
	"TYPE"                       , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA0'                 , ; //X3_ARQUIVO
	'06'                 , ; //X3_ORDEM
	'YA0_HASH'                   , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	50                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"HASH"                                                                 , ; //X3_TITULO
	"HASH"                       , ; //X3_TITSPA
	"HASH"                       , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA0'                 , ; //X3_ARQUIVO
	'07'                 , ; //X3_ORDEM
	'YA0_URL'                   , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	250                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"URL"                                                                 , ; //X3_TITULO
	"URL"                       , ; //X3_TITSPA
	"URL"                       , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA0'                 , ; //X3_ARQUIVO
	'08'                 , ; //X3_ORDEM
	'YA0_URLHML'                   , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	250                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"URL_SANDBOX"                                                                 , ; //X3_TITULO
	"URL_SANDBOX"                       , ; //X3_TITSPA
	"URL_SANDBOX"                       , ; //X3_TITENG
	"URL SandBox"                       , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA0'                 , ; //X3_ARQUIVO
	'09'                 , ; //X3_ORDEM
	'YA0_TECHFI'        , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	6                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Codigo da Empresa TECHFI "                                                                 , ; //X3_TITULO
	"Codigo Empresa TECHFI"                       , ; //X3_TITSPA
	"Code Campany TECHFI"                       , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME

	aAdd( aSX3, { ;
		'YA0'                 , ; //X3_ARQUIVO
	'10'                         , ; //X3_ORDEM
	'YA0_GRUPO'                   , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	30                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Grupo SAS"                                                          , ; //X3_TITULO
	"Grupo SAS"                      , ; //X3_TITSPA
	"Grupo SAS"                   , ; //X3_TITENG
	"Grupo Managersaas"                                , ; //X3_DESCRIC
	"Grupo Managersaas"                                , ; //X3_DESCSPA
	"Grupo Managersaas"                                   , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'V'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME

	aAdd( aSX3, { ;
		'YA0'                 , ; //X3_ARQUIVO
	'10'                         , ; //X3_ORDEM
	'YA0_METOD'                   , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	15                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Method"                                                          , ; //X3_TITULO
	"Method"                      , ; //X3_TITSPA
	"Method"                   , ; //X3_TITENG
	"Metodo (POST/GET/PUT)"                                , ; //X3_DESCRIC
	"Metodo (POST/GET/PUT)"                                , ; //X3_DESCSPA
	"Metodo (POST/GET/PUT)"                                   , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'V'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME


	//
	//
	// Campos Tabela YA1
	//
	aAdd( aSX3, { ;
		'YA1'                 , ; //X3_ARQUIVO
	'01'                 , ; //X3_ORDEM
	'YA1_FILIAL'               , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	TamSX3("E1_FILIAL")[01]                   , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Filial"                                                             , ; //X3_TITULO
	"Filial"                   , ; //X3_TITSPA
	"Filial"                   , ; //X3_TITENG
	"Filial do Sistema"                    , ; //X3_DESCRIC
	"Filial do Sistema"                    , ; //X3_DESCSPA
	"Filial do Sistema"                    , ; //X3_DESCENG
	'@!'                 , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	1                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	''                  , ; //X3_VISUAL
	''                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	'033'                 , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	''                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	''                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA1'                 , ; //X3_ARQUIVO
	'02'                 , ; //X3_ORDEM
	'YA1_PREFIX'               , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	3                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Prefixo"                                                             , ; //X3_TITULO
	"Prefixo"                   , ; //X3_TITSPA
	"Prefixo"                   , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA1'                 , ; //X3_ARQUIVO
	'03'                 , ; //X3_ORDEM
	'YA1_NUM'                   , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	9                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Numero Tit"                                                         , ; //X3_TITULO
	"Numero Tit"                  , ; //X3_TITSPA
	"Numero Tit"               , ; //X3_TITENG
	"Numero Titulo"                                 , ; //X3_DESCRIC
	"Numero Titulo"                                 , ; //X3_DESCSPA
	"Numero Titulo"                                    , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA1'                 , ; //X3_ARQUIVO
	'04'                 , ; //X3_ORDEM
	'YA1_PARCEL'               , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	2                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Parcela"                                                             , ; //X3_TITULO
	"Parcela"                   , ; //X3_TITSPA
	"Parcela"                   , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA1'                 , ; //X3_ARQUIVO
	'05'                 , ; //X3_ORDEM
	'YA1_TIPO'                   , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	3                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Tipo"                                                                 , ; //X3_TITULO
	"Tipo"                       , ; //X3_TITSPA
	"Tipo"                       , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA1'                 , ; //X3_ARQUIVO
	'06'                 , ; //X3_ORDEM
	'YA1_SPEED'                   , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	20                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"ID SpeedLeef"                                                         , ; //X3_TITULO
	"ID SpeedLeef"                  , ; //X3_TITSPA
	"ID SpeedLeef"               , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA1'                 , ; //X3_ARQUIVO
	'07'                 , ; //X3_ORDEM
	'YA1_ITSSIT'               , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	3                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Sit. SPEED"                                                         , ; //X3_TITULO
	"Sit. SPEED"                  , ; //X3_TITSPA
	"Sit. SPEED"               , ; //X3_TITENG
	"Situação SPEED Leef"                               , ; //X3_DESCRIC
	"Situação SPEED Leef"                               , ; //X3_DESCSPA
	"Situação SPEED Leef"                                  , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA1'                 , ; //X3_ARQUIVO
	'08'                 , ; //X3_ORDEM
	'YA1_NRDOC'                   , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	10                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Numero Doc"                                                         , ; //X3_TITULO
	"Numero Doc"                  , ; //X3_TITSPA
	"Numero Doc"               , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA1'                 , ; //X3_ARQUIVO
	'09'                 , ; //X3_ORDEM
	'YA1_NOSSON'               , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	10                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Nosso numero"                                                         , ; //X3_TITULO
	"Nosso numero"                  , ; //X3_TITSPA
	"Nosso numero"               , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA1'                 , ; //X3_ARQUIVO
	'10'                 , ; //X3_ORDEM
	'YA1_IDIMP'                   , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	20                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"ID IMPRESSAO"                                                         , ; //X3_TITULO
	"ID IMPRESSAO"                  , ; //X3_TITSPA
	"ID IMPRESSAO"               , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA1'                 , ; //X3_ARQUIVO
	'11'                 , ; //X3_ORDEM
	'YA1_PORTAD'               , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	3                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Portador"                                                             , ; //X3_TITULO
	"Portador"                   , ; //X3_TITSPA
	"Portador"                   , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	'@!'                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'V'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA1'                 , ; //X3_ARQUIVO
	'12'                 , ; //X3_ORDEM
	'YA1_AGEDEP'               , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	5                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Depositaria"                                                         , ; //X3_TITULO
	"Depositaria"                  , ; //X3_TITSPA
	"Depositaria"               , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	'@!'                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'V'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA1'                 , ; //X3_ARQUIVO
	'13'                 , ; //X3_ORDEM
	'YA1_CONTA'                   , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	10                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Num da Conta"                                                         , ; //X3_TITULO
	"Num da Conta"                  , ; //X3_TITSPA
	"Num da Conta"               , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	'@!'                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'V'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA1'                 , ; //X3_ARQUIVO
	'14'                 , ; //X3_ORDEM
	'YA1_MOTIVO'                  , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	200                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Motivo Situação"                                                     , ; //X3_TITULO
	"Motivo Situação"                 , ; //X3_TITSPA
	"Motivo Situação"                , ; //X3_TITENG
	"Motivo Situação"                                , ; //X3_DESCRIC
	"Motivo Situação"                                , ; //X3_DESCSPA
	"Motivo Situação"                                   , ; //X3_DESCENG
	'@!'                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'V'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA1'                 , ; //X3_ARQUIVO
	'15'                 , ; //X3_ORDEM
	'YA1_DTREM'                   , ; //X3_CAMPO
	'D'                  , ; //X3_TIPO
	8                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Data Remessa"                                                         , ; //X3_TITULO
	"Data Remessa"                     , ; //X3_TITSPA
	"Data Remessa"                    , ; //X3_TITENG
	"Data Remessa"                                    , ; //X3_DESCRIC
	"Data Remessa"                                    , ; //X3_DESCSPA
	"Data Remessa"                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'V'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA1'                 , ; //X3_ARQUIVO
	'16'                 , ; //X3_ORDEM
	'YA1_HRREM'                      , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	10                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Hora Remessa"                                                        , ; //X3_TITULO
	"Hora Remessa"                     , ; //X3_TITSPA
	"Hora Remessa"                    , ; //X3_TITENG
	"Hora Remessa"                                    , ; //X3_DESCRIC
	"Hora Remessa"                                    , ; //X3_DESCSPA
	"Hora Remessa"                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'V'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA1'                 , ; //X3_ARQUIVO
	'17'                 , ; //X3_ORDEM
	'YA1_TECHFI'                      , ; //X3_CAMPO
	'C'                , ; //X3_TIPO
	6                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Codigo da Empresa TECHFI "                                                                 , ; //X3_TITULO
	"Cod. TECHFI"                       , ; //X3_TITSPA
	"Code TECHFI"                       , ; //X3_TITENG
	"Codigo da Empresa TECHFI"                                    , ; //X3_DESCRIC
	"Codigo da Empresa TECHFI"                                    , ; //X3_DESCSPA
	"Codigo da Empresa TECHFI"                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'V'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA1'                 , ; //X3_ARQUIVO
	'18'                 , ; //X3_ORDEM
	'YA1_URLBOL'                  , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	200                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Url do Boleto"                                                     , ; //X3_TITULO
	"Url do Boleto"                 , ; //X3_TITSPA
	"Url do Boleto"                , ; //X3_TITENG
	"Url do Boleto"                                , ; //X3_DESCRIC
	"Url do Boleto"                                , ; //X3_DESCSPA
	"Url do Boleto"                                   , ; //X3_DESCENG
	'@!'                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'V'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME

	aAdd( aSX3, { ;
		'YA1'                 , ; //X3_ARQUIVO
	'19'                 , ; //X3_ORDEM
	'YA1_PDFBOL'                  , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	200                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Pdf do Boleto"                                                     , ; //X3_TITULO
	"Pdf do Boleto"                 , ; //X3_TITSPA
	"Pdf do Boleto"                , ; //X3_TITENG
	"Pdf do Boleto"                                , ; //X3_DESCRIC
	"Pdf do Boleto"                                , ; //X3_DESCSPA
	"Pdf do Boleto"                                   , ; //X3_DESCENG
	'@!'                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'V'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME





	//
	// Campos Tabela YA3
	//
	aAdd( aSX3, { ;
		'YA3'                 , ; //X3_ARQUIVO
	'01'                 , ; //X3_ORDEM
	'YA3_FILIAL'               , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	TamSX3("E1_FILIAL")[01]                   , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Filial"                                                             , ; //X3_TITULO
	"Filial"                   , ; //X3_TITSPA
	"Filial"                   , ; //X3_TITENG
	"Filial do Sistema"                    , ; //X3_DESCRIC
	"Filial do Sistema"                    , ; //X3_DESCSPA
	"Filial do Sistema"                    , ; //X3_DESCENG
	'@!'                 , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	1                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	''                  , ; //X3_VISUAL
	''                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	'033'                 , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	''                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	''                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA3'                 , ; //X3_ARQUIVO
	'02'                 , ; //X3_ORDEM
	'YA3_TECHFI'        , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	6                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Codigo da Empresa TECHFI "                                                                 , ; //X3_TITULO
	"Codigo Empresa TECHFI"                       , ; //X3_TITSPA
	"Code Campany TECHFI"                       , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA3'                 , ; //X3_ARQUIVO
	'03'                 , ; //X3_ORDEM
	'YA3_KEY'        , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	150                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Key do Header"                                                                 , ; //X3_TITULO
	"Key Header "                       , ; //X3_TITSPA
	"API Key Header"                       , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA3'                 , ; //X3_ARQUIVO
	'04'                 , ; //X3_ORDEM
	'YA3_VALUE'        , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	250                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Valor da Key"                                                                 , ; //X3_TITULO
	"Valor da Key"                       , ; //X3_TITSPA
	"Key Value"                       , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME

	//
	// Campos Tabela YA4
	//
	aAdd( aSX3, { ;
		'YA4'                 , ; //X3_ARQUIVO
	'01'                 , ; //X3_ORDEM
	'YA4_FILIAL'               , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	TamSX3("E1_FILIAL")[01]                   , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Filial"                                                             , ; //X3_TITULO
	"Filial"                   , ; //X3_TITSPA
	"Filial"                   , ; //X3_TITENG
	"Filial do Sistema"                    , ; //X3_DESCRIC
	"Filial do Sistema"                    , ; //X3_DESCSPA
	"Filial do Sistema"                    , ; //X3_DESCENG
	'@!'                 , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	1                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	''                  , ; //X3_VISUAL
	''                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	'033'                 , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	''                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	''                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA4'                 , ; //X3_ARQUIVO
	'02'                 , ; //X3_ORDEM
	'YA4_TECHFI'        , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	6                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Codigo da Empresa TECHFI "                                                                 , ; //X3_TITULO
	"Codigo Empresa TECHFI"                       , ; //X3_TITSPA
	"Code Campany TECHFI"                       , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA4'                 , ; //X3_ARQUIVO
	'03'                 , ; //X3_ORDEM
	'YA4_METOD'        , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	15                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Metodo"                                                                 , ; //X3_TITULO
	"Metodo "                       , ; //X3_TITSPA
	"Methodo"                       , ; //X3_TITENG
	"Metodo utilizado (POST/GET/PUT/PATCH/DELETE)"                                    , ; //X3_DESCRIC
	"Metodo utilizado (POST/GET/PUT/PATCH/DELETE)"                                    , ; //X3_DESCSPA
	"Used MEthod (POST/GET/PUT/PATCH/DELETE)"                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA4'                 , ; //X3_ARQUIVO
	'04'                 , ; //X3_ORDEM
	'YA4_FUNTEC'        , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	50                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Funcao da TechFin"                                                            , ; //X3_TITULO
	"Funcion de TechFin"                       , ; //X3_TITSPA
	"Techfin Function"                       , ; //X3_TITENG
	"Funcao da TEchfin na URL"                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA4'                 , ; //X3_ARQUIVO
	'05'                 , ; //X3_ORDEM
	'YA4_PARAM'        , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	250                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Parametro"                                                            , ; //X3_TITULO
	"Parametro"                       , ; //X3_TITSPA
	"Parameter"                       , ; //X3_TITENG
	"Parametro/Campo da Funcao da Techfin"                                    , ; //X3_DESCRIC
	"Parametro/Campo da la Funcion de Techfin"                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME

	aAdd( aSX3, { ;
		'YA4'                 , ; //X3_ARQUIVO
	'06'                 , ; //X3_ORDEM
	'YA4_ORIGEN'        , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	20                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Origen"                                                            , ; //X3_TITULO
	"Origen"                       , ; //X3_TITSPA
	"Source"                       , ; //X3_TITENG
	"Origen da Rquisição de dentro do Protheus"                                    , ; //X3_DESCRIC
	"Origen da Rquisição de dentro do Protheus"                                    , ; //X3_DESCSPA
	"Request Source from Protheus"                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME

	aAdd( aSX3, { ;
		'YA4'                 , ; //X3_ARQUIVO
	'07'                 , ; //X3_ORDEM
	'YA4_DADOS'        , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	250                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Dados para envio/retorno"                                                            , ; //X3_TITULO
	"Origen de los datos"                       , ; //X3_TITSPA
	"Source Data"                       , ; //X3_TITENG
	"Origen da dos dados de dentro do Protheus"                                    , ; //X3_DESCRIC
	"Origen de los  datos del Protheus"                                    , ; //X3_DESCSPA
	"Data Source from Protheus"                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA4'                 , ; //X3_ARQUIVO
	'08'                 , ; //X3_ORDEM
	'YA4_TIPOT'        , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	3                   , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Dados para envio/retorno"                                                            , ; //X3_TITULO
	"Origen de los datos"                       , ; //X3_TITSPA
	"Source Data"                       , ; //X3_TITENG
	"Origen da dos dados de dentro do Protheus"                                    , ; //X3_DESCRIC
	"Origen de los  datos del Protheus"                                    , ; //X3_DESCSPA
	"Data Source from Protheus"                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA4'                 , ; //X3_ARQUIVO
	'09'                 , ; //X3_ORDEM
	'YA4_FOLDER'               , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	250                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Folder"                                                             , ; //X3_TITULO
	"Folder"                   , ; //X3_TITSPA
	"Folder"                   , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA5'                 , ; //X3_ARQUIVO
	'01'                 , ; //X3_ORDEM
	'YA5_FILIAL'               , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	TamSX3("E1_FILIAL")[01]                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Filial"                                                             , ; //X3_TITULO
	"Filial"                   , ; //X3_TITSPA
	"Filial"                   , ; //X3_TITENG
	"Filial do Sistema"                    , ; //X3_DESCRIC
	"Filial do Sistema"                    , ; //X3_DESCSPA
	"Filial do Sistema"                    , ; //X3_DESCENG
	'@!'                 , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	1                   , ; //X3_NIVEL
	Chr(254) + Chr(192) , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                 , ; //X3_PROPRI
	'N'                 , ; //X3_BROWSE
	''                  , ; //X3_VISUAL
	''                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	'033'               , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	''                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	''                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA5'                 , ; //X3_ARQUIVO
	'02'                 , ; //X3_ORDEM
	'YA5_TECHFI'               , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	6                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Cod.TechFin"                                                             , ; //X3_TITULO
	"Cod.TechFin"                   , ; //X3_TITSPA
	"Cod.TechFin"                   , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'S'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA5'                 , ; //X3_ARQUIVO
	'03'                 , ; //X3_ORDEM
	'YA5_NOME'                   , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	25                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Nome"                                                                 , ; //X3_TITULO
	"Nome"                       , ; //X3_TITSPA
	"Nome"                       , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'S'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA5'                 , ; //X3_ARQUIVO
	'04'                 , ; //X3_ORDEM
	'YA5_HASH'                   , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	100                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"HASH"                                                                 , ; //X3_TITULO
	"HASH"                       , ; //X3_TITSPA
	"HASH"                       , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA5'                 , ; //X3_ARQUIVO
	'05'                 , ; //X3_ORDEM
	'YA5_URL'                   , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	250                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Url Producao"                                                                 , ; //X3_TITULO
	"Url Producao"                       , ; //X3_TITSPA
	"Url Producao"                       , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'S'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA5'                 , ; //X3_ARQUIVO
	'06'                 , ; //X3_ORDEM
	'YA5_URLHML'                   , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	250                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Url SandBox"                                                                 , ; //X3_TITULO
	"Url SandBox"                       , ; //X3_TITSPA
	"Url SandBox"                       , ; //X3_TITENG
	"Url SandBox"                       , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'S'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME


// SX6 - Log dos WebHooks.
/*
	aAdd( aSX3, { ;
		'YA6'                 , ; //X3_ARQUIVO
	'01'                 , ; //X3_ORDEM
	'YA6_FILIAL'               , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	TamSX3("E1_FILIAL")[01]                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Filial"                                                             , ; //X3_TITULO
	"Filial"                   , ; //X3_TITSPA
	"Filial"                   , ; //X3_TITENG
	"Filial do Sistema"                    , ; //X3_DESCRIC
	"Filial do Sistema"                    , ; //X3_DESCSPA
	"Filial do Sistema"                    , ; //X3_DESCENG
	'@!'                 , ; //X3_PICTURE
	''                  , ; //X3_VALID
	cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	1                   , ; //X3_NIVEL
	Chr(254) + Chr(192) , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                 , ; //X3_PROPRI
	'N'                 , ; //X3_BROWSE
	''                  , ; //X3_VISUAL
	''                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	'033'               , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	''                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	''                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA6'                 , ; //X3_ARQUIVO
	'02'                 , ; //X3_ORDEM
	'YA6_SPEED'               , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	20                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Id SpeedLeef"                                                             , ; //X3_TITULO
	"Id SpeedLeef"                   , ; //X3_TITSPA
	"Id SpeedLeef"                   , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
	cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'S'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA6'                 , ; //X3_ARQUIVO
	'03'                 , ; //X3_ORDEM
	'YA6_PAYLOAD'                   , ; //X3_CAMPO
	'M'                  , ; //X3_TIPO
	0                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"PAYLOAD"                                                                 , ; //X3_TITULO
	"PAYLOAD"                       , ; //X3_TITSPA
	"PAYLOAD"                       , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'S'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA6'                 , ; //X3_ARQUIVO
	'04'                 , ; //X3_ORDEM
	'YA6_IDWEBH'                   , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	20                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Id de envio do WebHook"                                                                 , ; //X3_TITULO
	"Id de envio do WebHook"                       , ; //X3_TITSPA
	"Id de envio do WebHook"                       , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME

*/


// #################################################################################################################
// ################################ AJUSTES EM TABELAS PADROES #####################################################
// #################################################################################################################
	//
	// Campos Tabela SF2
	//
	aAdd( aSX3, { ;
		'SF2'                 , ; //X3_ARQUIVO
	''                     , ; //X3_ORDEM
	'F2_SLFLAG'                      , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	1                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Speed Flag"                                                         , ; //X3_TITULO
	"Speed Flag"                  , ; //X3_TITSPA
	"Speed Flag"               , ; //X3_TITENG
	"Speed Leef Flag"                                  , ; //X3_DESCRIC
	"Speed Leef Flag"                                , ; //X3_DESCSPA
	"Speed Leef Flag"                                   , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'V'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME

	//
	// Campos Tabela SA1
	//
	aAdd( aSX3, { ;
		'SA1'                 , ; //X3_ARQUIVO
	''                      , ; //X3_ORDEM
	'A1_SLGERA'                   , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	1                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Gerar SPEED"                                                         , ; //X3_TITULO
	"Gerar SPEED"                  , ; //X3_TITSPA
	"Gerar SPEED"               , ; //X3_TITENG
	"Gerar SPEED Leef"                    , ; //X3_DESCRIC
	"Gerar SPEED Leef"                    , ; //X3_DESCSPA
	"Gerar SPEED Leef"                                      , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
	'x       x       x       x       x       x       x       x       x       x       x       x       x       x       x x     ',;  //X3_USADO
	'"N"'                 , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	'Pertence("S|N")'                , ; //X3_VLDUSER
	'S=Sim; N=Não'               , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME


	/*
	    Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     , ; //X3_USADO
*/

	//
	// Campos Tabela SE1
	//
	aAdd( aSX3, { ;
		'SE1'                 , ; //X3_ARQUIVO
	''                     , ; //X3_ORDEM
	'E1_IDSPEED'                  , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	20                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"ID SpeedLeef"                                                         , ; //X3_TITULO
	"ID SpeedLeef"                  , ; //X3_TITSPA
	"ID SpeedLeef"               , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'V'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'SE1'                 , ; //X3_ARQUIVO
	''                      , ; //X3_ORDEM
	'E1_ITSSIT'                   , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	3                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Sit. SPEED"                                                         , ; //X3_TITULO
	"Sit. SPEED"                  , ; //X3_TITSPA
	"Sit. SPEED"               , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
cX3_USADO     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'V'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	nPosArq := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ARQUIVO" } )
	nPosOrd := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ORDEM"   } )
	nPosCpo := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_CAMPO"   } )
	nPosTam := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_TAMANHO" } )
	nPosSXG := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_GRPSXG"  } )
	nPosVld := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_VALID"   } )
	aSort( aSX3,,, { |x,y| x[nPosArq]+x[nPosOrd]+x[nPosCpo] < y[nPosArq]+y[nPosOrd]+y[nPosCpo] } )
	// oProcess:SetRegua2( Len( aSX3 ) )
	dbSelectArea( "SX3" )
	dbSetOrder( 2 )
	cAliasAtu := ""
	For nI := 1 To Len( aSX3 )
		//
		// Verifica se o campo faz parte de um grupo e ajusta tamanho
		//
		If !Empty( aSX3[nI][nPosSXG] )
			SXG->( dbSetOrder( 1 ) )
			If SXG->( MSSeek( aSX3[nI][nPosSXG] ) )
				If aSX3[nI][nPosTam] <> SXG->XG_SIZE
					aSX3[nI][nPosTam] := SXG->XG_SIZE
					AutoGrLog( STR0061 + aSX3[nI][nPosCpo] + STR0062 + ; //"O tamanho do campo "###" NÃO atualizado e foi mantido em ["
					AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF + ;
						STR0063 + SXG->XG_GRUPO + "]" + CRLF ) //" por pertencer ao grupo de campos ["
				EndIf
			EndIf
		EndIf
		SX3->( dbSetOrder( 2 ) )
		If !( aSX3[nI][nPosArq] $ cAlias )
			cAlias += aSX3[nI][nPosArq] + "/"
			aAdd( aArqUpd, aSX3[nI][nPosArq] )
		EndIf
		If !SX3->( dbSeek( PadR( aSX3[nI][nPosCpo], nTamSeek ) ) )
			Conout("Campo --> " + AllToChar(aSX3[nI][nPosCpo]))
			//
			// Busca ultima ocorrencia do alias
			//
			If ( aSX3[nI][nPosArq] <> cAliasAtu )
				cSeqAtu   := "00"
				cAliasAtu := aSX3[nI][nPosArq]
				dbSetOrder( 1 )
				SX3->( dbSeek( cAliasAtu + "ZZ", .T. ) )
				dbSkip( -1 )
				If ( SX3->X3_ARQUIVO == cAliasAtu )
					cSeqAtu := SX3->X3_ORDEM
				EndIf
				nSeqAtu := Val( RetAsc( cSeqAtu, 3, .F. ) )
			EndIf
			nSeqAtu++
			cSeqAtu := RetAsc( Str( nSeqAtu ), 2, .T. )
			RecLock( "SX3", .T. )
			For nJ := 1 To Len( aSX3[nI] )
				If nJ == nPosOrd  // Ordem
					SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), cSeqAtu ) )
					Conout("Campo --> " + AllToChar(aEstrut[nJ][1]))
				ElseIf aEstrut[nJ][2] > 0
					SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ] ) )
				EndIf
			Next nJ
			dbCommit()
			MsUnLock()
			AutoGrLog( STR0064 + aSX3[nI][nPosCpo] ) //"Criado campo "
		EndIf
//		oProcess:IncRegua2( STR0082 ) //"Atualizando Campos de Tabelas (SX3)..."
	Next nI
	oFont := TFont():New(,,-16,.T.,.T.,,,,,)
	TSay():New(104,15,{|| STR0082 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." },oPanel,,oFont,,,,.T.,CLR_BLUE,)// 'Envio de Cartas de Cobrança'
	AutoGrLog( CRLF + STR0060 + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"
Return NIL


//--------------------------------------------------------------------
//## Função de processamento da gravação do SIX - Indices
//--------------------------------------------------------------------
Static Function FSAtuSIX(oPanel as object)
	Local aEstrut   := {}
	Local aSIX      := {}
	Local lAlt      := .F.
	Local lDelInd   := .F.
	Local nI        := 0
	Local nJ        := 0
	AutoGrLog( STR0055 + " SIX" + CRLF ) //"Ínicio da Atualização"
	aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
		"DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }
	//
	// Tabela YA0
	//
	aAdd( aSIX, { ;
		'YA0'                 , ; //INDICE
	'1'                  , ; //ORDEM
	'YA0_FILIAL+YA0_FUNCAO'                            , ; //CHAVE
	"Funcao"                               , ; //DESCRICAO
	"Funcao"                               , ; //DESCSPA
	"Funcao"                               , ; //DESCENG
	'U'                  , ; //PROPRI
	''                  , ; //F3
	''                  , ; //NICKNAME
	'N'                  } ) //SHOWPESQ
	aAdd( aSIX, { ;
		'YA0'                 , ; //INDICE
	'2'                  , ; //ORDEM
	'YA0_FILIAL+YA0_TECHFI+YA0_FUNCAO'                            , ; //CHAVE
	"Empresa TECHFI+Funcao"                               , ; //DESCRICAO
	"Company TECHFI + Function "                               , ; //DESCSPA
	"Empresa TECHFI + función"                               , ; //DESCENG
	'U'                  , ; //PROPRI
	''                  , ; //F3
	''                  , ; //NICKNAME
	'N'                  } ) //SHOWPESQ
	//
	// Tabela YA1
	//
	aAdd( aSIX, { ;
		'YA1'                 , ; //INDICE
	'1'                  , ; //ORDEM
	'YA1_FILIAL+YA1_PREFIX+YA1_NUM+YA1_PARCEL+YA1_TIPO'                     , ; //CHAVE
	"Prefixo+Numero Tit+Parcela+Tipo"                                     , ; //DESCRICAO
	"Prefixo+Numero Tit+Parcela+Tipo"          , ; //DESCSPA
	"Prefixo+Numero Tit+Parcela+Tipo"          , ; //DESCENG
	'U'                  , ; //PROPRI
	''                  , ; //F3
	''                  , ; //NICKNAME
	'N'                  } ) //SHOWPESQ
	aAdd( aSIX, { ;
		'YA1'                 , ; //INDICE
	'2'                  , ; //ORDEM
	'YA1_FILIAL+YA1_SPEED'                                        , ; //CHAVE
	"ID SpeedLeef"                               , ; //DESCRICAO
	"ID SpeedLeef"                           , ; //DESCSPA
	"ID SpeedLeef"                           , ; //DESCENG
	'U'                  , ; //PROPRI
	''                  , ; //F3
	''                  , ; //NICKNAME
	'N'                  } ) //SHOWPESQ
	aAdd( aSIX, { ;
		'YA1'                 , ; //INDICE
	'3'                  , ; //ORDEM
	'YA1_FILIAL+YA1_NRDOC'                            , ; //CHAVE
	"Numero Doc"                               , ; //DESCRICAO
	"Numero Doc"                           , ; //DESCSPA
	"Numero Doc"                           , ; //DESCENG
	'U'                  , ; //PROPRI
	''                  , ; //F3
	''                  , ; //NICKNAME
	'N'                  } ) //SHOWPESQ
	aAdd( aSIX, { ;
		'YA1'                 , ; //INDICE
	'4'                  , ; //ORDEM
	'YA1_FILIAL+YA1_NOSSON'                            , ; //CHAVE
	"Nosso numero"                               , ; //DESCRICAO
	"Nosso numero"                           , ; //DESCSPA
	"Nosso numero"                           , ; //DESCENG
	'U'                  , ; //PROPRI
	''                  , ; //F3
	''                  , ; //NICKNAME
	'N'                  } ) //SHOWPESQ

	aAdd( aSIX, { ;
		'YA3'                 , ; //INDICE
	'1'                  , ; //ORDEM
	'YA3_FILIAL+YA3_TECHFI+YA3_KEY'                            , ; //CHAVE
	"TECHFI+Header"                               , ; //DESCRICAO
	"TECHFI+Header"                           , ; //DESCSPA
	"TECHFI+Header"                           , ; //DESCENG
	'U'                  , ; //PROPRI
	''                  , ; //F3
	''                  , ; //NICKNAME
	'N'                  } ) //SHOWPESQ

	aAdd( aSIX, { ;
		'YA4'                 , ; //INDICE
	'1'                  , ; //ORDEM
	'YA4_FILIAL+YA4_TECHFI+YA4_METOD+YA4_FUNTEC+YA4_PARAM'  , ; //CHAVE
	"TECHFI+METHODO+FUNCTEC+PARAM"                               , ; //DESCRICAO
	"TECHFI+METHODO+FUNCTEC+PARAM"                           , ; //DESCSPA
	"TECHFI+METHODO+FUNCTEC+PARAM"                           , ; //DESCENG
	'U'                  , ; //PROPRI
	''                  , ; //F3
	''                  , ; //NICKNAME
	'N'                  } ) //SHOWPESQ

	aAdd( aSIX, { ;
		'YA5'                 , ; //INDICE
	'1'                  , ; //ORDEM
	'YA5_FILIAL+YA5_TECHFI'                            , ; //CHAVE
	"TECHFI"                               , ; //DESCRICAO
	"TECHFI"                           , ; //DESCSPA
	"TECHFI"                           , ; //DESCENG
	'U'                  , ; //PROPRI
	''                  , ; //F3
	''                  , ; //NICKNAME
	'N'                  } ) //SHOWPESQ

/*
	aAdd( aSIX, { ;
		'YA6'                 , ; //INDICE
	'1'                  , ; //ORDEM
	'YA6_FILIAL+YA6_SPEED'                        , ; //CHAVE
	"TECHFI"                               , ; //DESCRICAO
	"TECHFI"                           , ; //DESCSPA
	"TECHFI"                           , ; //DESCENG
	'U'                  , ; //PROPRI
	''                  , ; //F3
	''                  , ; //NICKNAME
	'N'                  } ) //SHOWPESQ

	aAdd( aSIX, { ;
		'YA6'                 , ; //INDICE
	'2'                  , ; //ORDEM
	'YA6_FILIAL+YA6_IDWEBH'                    , ; //CHAVE
	"TECHFI"                               , ; //DESCRICAO
	"TECHFI"                           , ; //DESCSPA
	"TECHFI"                           , ; //DESCENG
	'U'                  , ; //PROPRI
	''                  , ; //F3
	'IDWHOOK'               , ; //NICKNAME
	'N'                  } ) //SHOWPESQ
*/
	//
	// Atualizando dicionário
	//
	// oProcess:SetRegua2( Len( aSIX ) )
	dbSelectArea( "SIX" )
	SIX->( dbSetOrder( 1 ) )
	For nI := 1 To Len( aSIX )
		lAlt    := .F.
		lDelInd := .F.
		If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
			AutoGrLog( STR0083 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] ) //"Índice criado "
		Else
			lAlt := .T.
			aAdd( aArqUpd, aSIX[nI][1] )
			If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "" ) == ;
					StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" )
				AutoGrLog( STR0143 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] ) //"Chave do índice alterado "
				lDelInd := .T. // Se for alteração precisa apagar o indice do banco
			EndIf
		EndIf
		RecLock( "SIX", !lAlt )
		For nJ := 1 To Len( aSIX[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
			EndIf
		Next nJ
		MsUnLock()
		dbCommit()
		If lDelInd
			TcInternal( 60, RetSqlName( aSIX[nI][1] ) + "|" + RetSqlName( aSIX[nI][1] ) + aSIX[nI][2] )
		EndIf
	//	oProcess:IncRegua2( STR0085 ) //"Atualizando índices..."
	Next nI
	oFont := TFont():New(,,-16,.T.,.T.,,,,,)
	TSay():New(114,15,{|| STR0085 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." },oPanel,,oFont,,,,.T.,CLR_BLUE,)// 'Envio de Cartas de Cobrança'
	AutoGrLog( CRLF + STR0060 + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"
Return NIL
//--------------------------------------------------------------------
//## Função de processamento da gravação do SX6 - Parâmetros
//--------------------------------------------------------------------
Static Function FSAtuSX6(oPanel as Object)
	Local aEstrut   := {}
	Local aSX6      := {}
	Local cAlias    := ""
	Local lContinua := .T.
	Local lReclock  := .T.
	Local nI        := 0
	Local nJ        := 0
	Local nTamFil   := Len( SX6->X6_FIL )
	Local nTamVar   := Len( SX6->X6_VAR )
	AutoGrLog( STR0055 + " SX6" + CRLF ) //"Ínicio da Atualização"
	aEstrut := { "X6_FIL"    , "X6_VAR"    , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , ;
		"X6_DSCSPA1", "X6_DSCENG1", "X6_DESC2"  , "X6_DSCSPA2", "X6_DSCENG2", "X6_CONTEUD", "X6_CONTSPA", ;
		"X6_CONTENG", "X6_PROPRI" , "X6_VALID"  , "X6_INIT"   , "X6_DEFPOR" , "X6_DEFSPA" , "X6_DEFENG" , ;
		"X6_PYME"   }
	DbSelectArea( "SM0" )
	DbSetOrder(1)
	DbSeek(SM0->M0_CODIGO)
	While !EOF()
		nSize := FWSizeFilial()
		cCodF    := PadR( AllTrim(SM0->M0_CODFIL), nSize )
		aAdd( aSX6, { ;
			cCodF                 , ; //X6_FIL
		'ITS_FDLOGS'               , ; //X6_VAR
		'C'                      , ; //X6_TIPO
		"SPEED Leef Diretório Download"                             , ; //X6_DESCRIC
		"SPEED Leef Diretório Download"              , ; //X6_DSCSPA
		"SPEED Leef Diretório Download"                                         , ; //X6_DSCENG
		""                                                                      , ; //X6_DESC1
		""                                          , ; //X6_DSCSPA1
		""                                                                      , ; //X6_DSCENG1
		''                  , ; //X6_DESC2
		''                  , ; //X6_DSCSPA2
		''                  , ; //X6_DSCENG2
		'\SpeedLeef\'               , ; //X6_CONTEUD
		''                  , ; //X6_CONTSPA
		''                  , ; //X6_CONTENG
		'U'                  , ; //X6_PROPRI
		''                  , ; //X6_VALID
		''                  , ; //X6_INIT
		''                  , ; //X6_DEFPOR
		''                  , ; //X6_DEFSPA
		''                  , ; //X6_DEFENG
		''                  } ) //X6_PYME
		aAdd( aSX6, { ;
			cCodF                 , ; //X6_FIL
		'ITS_NFTIME'               , ; //X6_VAR
		'N'                  , ; //X6_TIPO
		"SPEED Leef Time-out NF de Serviço"                         , ; //X6_DESCRIC
		"SPEED Leef Time-out NF de Serviço"          , ; //X6_DSCSPA
		"SPEED Leef Time-out NF de Serviço"                                     , ; //X6_DSCENG
		""                                                                      , ; //X6_DESC1
		""                                          , ; //X6_DSCSPA1
		""                                                                      , ; //X6_DSCENG1
		''                  , ; //X6_DESC2
		''                  , ; //X6_DSCSPA2
		''                  , ; //X6_DSCENG2
		'120'                 , ; //X6_CONTEUD
		''                  , ; //X6_CONTSPA
		''                  , ; //X6_CONTENG
		'U'                  , ; //X6_PROPRI
		''                  , ; //X6_VALID
		''                  , ; //X6_INIT
		''                  , ; //X6_DEFPOR
		''                  , ; //X6_DEFSPA
		''                  , ; //X6_DEFENG
		''                  } ) //X6_PYME
		aAdd( aSX6, { ;
			cCodF                 , ; //X6_FIL
		'ITS_TMOUT'                , ; //X6_VAR
		'N'                  , ; //X6_TIPO
		"SPEED Leef Tempo de time-out de"                         , ; //X6_DESCRIC
		"SPEED Leef Tempo de time-out de"          , ; //X6_DSCSPA
		"SPEED Leef Tempo de time-out de"                                       , ; //X6_DSCENG
		"espera de resposta da tecnospeed"                                      , ; //X6_DESC1
		"espera de resposta da tecnospeed"          , ; //X6_DSCSPA1
		"espera de resposta da tecnospeed"                                      , ; //X6_DSCENG1
		''                  , ; //X6_DESC2
		''                  , ; //X6_DSCSPA2
		''                  , ; //X6_DSCENG2
		'120'                 , ; //X6_CONTEUD
		''                  , ; //X6_CONTSPA
		''                  , ; //X6_CONTENG
		'U'                  , ; //X6_PROPRI
		''                  , ; //X6_VALID
		''                  , ; //X6_INIT
		''                  , ; //X6_DEFPOR
		''                  , ; //X6_DEFSPA
		''                  , ; //X6_DEFENG
		''                  } ) //X6_PYME
		aAdd( aSX6, { ;
			cCodF                 , ; //X6_FIL
		'SL_PORTAUT'               , ; //X6_VAR
		'C'                  , ; //X6_TIPO
		"SPEED Leef Portador Automatico"                         , ; //X6_DESCRIC
		""                                          , ; //X6_DSCSPA
		""                                                                      , ; //X6_DSCENG
		""                                                                      , ; //X6_DESC1
		""                                          , ; //X6_DSCSPA1
		""                                                                      , ; //X6_DSCENG1
		''                  , ; //X6_DESC2
		''                  , ; //X6_DSCSPA2
		''                  , ; //X6_DSCENG2
		''                     , ; //X6_CONTEUD
		''                  , ; //X6_CONTSPA
		''                  , ; //X6_CONTENG
		'U'                  , ; //X6_PROPRI
		''                  , ; //X6_VALID
		''                  , ; //X6_INIT
		''                  , ; //X6_DEFPOR
		''                  , ; //X6_DEFSPA
		''                  , ; //X6_DEFENG
		''                  } ) //X6_PYME
		aAdd( aSX6, { ;
			cCodF                 , ; //X6_FIL
		'SL_AGETAUT'               , ; //X6_VAR
		'C'                  , ; //X6_TIPO
		"SPEED Leef Agencia Automatica"                             , ; //X6_DESCRIC
		""                                        , ; //X6_DSCSPA
		""                                                                      , ; //X6_DSCENG
		""                                                                      , ; //X6_DESC1
		""                                          , ; //X6_DSCSPA1
		""                                                                      , ; //X6_DSCENG1
		''                  , ; //X6_DESC2
		''                  , ; //X6_DSCSPA2
		''                  , ; //X6_DSCENG2
		''                     , ; //X6_CONTEUD
		''                  , ; //X6_CONTSPA
		''                  , ; //X6_CONTENG
		'U'                  , ; //X6_PROPRI
		''                  , ; //X6_VALID
		''                  , ; //X6_INIT
		''                  , ; //X6_DEFPOR
		''                  , ; //X6_DEFSPA
		''                  , ; //X6_DEFENG
		''                  } ) //X6_PYME
		aAdd( aSX6, { ;
			cCodF                 , ; //X6_FIL
		'SL_CONTAUT'               , ; //X6_VAR
		'C'                     , ; //X6_TIPO
		"SPEED Leef Conta Automatica"                             , ; //X6_DESCRIC
		""                                            , ; //X6_DSCSPA
		""                                                                      , ; //X6_DSCENG
		""                                                                      , ; //X6_DESC1
		""                                          , ; //X6_DSCSPA1
		""                                                                      , ; //X6_DSCENG1
		''                  , ; //X6_DESC2
		''                  , ; //X6_DSCSPA2
		''                  , ; //X6_DSCENG2
		''                     , ; //X6_CONTEUD
		''                  , ; //X6_CONTSPA
		''                  , ; //X6_CONTENG
		'U'                  , ; //X6_PROPRI
		''                  , ; //X6_VALID
		''                  , ; //X6_INIT
		''                  , ; //X6_DEFPOR
		''                  , ; //X6_DEFSPA
		''                  , ; //X6_DEFENG
		''                  } ) //X6_PYME
		aAdd( aSX6, { ;
			cCodF                 , ; //X6_FIL
		'SL_PRHMBL'             , ; //X6_VAR
		'C'                     , ; //X6_TIPO
		"SPEED LEEF FIN - Ambiente "                             , ; //X6_DESCRIC
		""                                            , ; //X6_DSCSPA
		""                                                                      , ; //X6_DSCENG
		""                                                                      , ; //X6_DESC1
		""                                          , ; //X6_DSCSPA1
		""                                                                      , ; //X6_DSCENG1
		'1-Producao/2-Homologação'           , ; //X6_DESC2
		''                  , ; //X6_DSCSPA2
		''                  , ; //X6_DSCENG2
		'2'                 , ; //X6_CONTEUD
		'2'                 , ; //X6_CONTSPA
		'2'                 , ; //X6_CONTENG
		'U'                  , ; //X6_PROPRI
		''                  , ; //X6_VALID
		''                  , ; //X6_INIT
		''                  , ; //X6_DEFPOR
		''                  , ; //X6_DEFSPA
		''                  , ; //X6_DEFENG
		''                  } ) //X6_PYME
		aAdd( aSX6, { ;
			cCodF                 , ; //X6_FIL
		'SL_PRHMNF'             , ; //X6_VAR
		'C'                     , ; //X6_TIPO
		"SPEED LEEF NF - Ambiente "                             , ; //X6_DESCRIC
		""                                            , ; //X6_DSCSPA
		""                                                                      , ; //X6_DSCENG
		""                                                                      , ; //X6_DESC1
		""                                          , ; //X6_DSCSPA1
		""                                                                      , ; //X6_DSCENG1
		'1-Producao/2-Homologação'           , ; //X6_DESC2
		''                  , ; //X6_DSCSPA2
		''                  , ; //X6_DSCENG2
		'2'                 , ; //X6_CONTEUD
		'2'                 , ; //X6_CONTSPA
		'2'                 , ; //X6_CONTENG
		'U'                  , ; //X6_PROPRI
		''                  , ; //X6_VALID
		''                  , ; //X6_INIT
		''                  , ; //X6_DEFPOR
		''                  , ; //X6_DEFSPA
		''                  , ; //X6_DEFENG
		''                  } ) //X6_PYME
		aAdd( aSX6, { ;
			cCodF                 , ; //X6_FIL
		'SL_TECHFI'               , ; //X6_VAR
		'C'                     , ; //X6_TIPO
		"Cd. Empresa TECHFIN "                             , ; //X6_DESCRIC
		""                                            , ; //X6_DSCSPA
		""                                                                      , ; //X6_DSCENG
		""                                                                      , ; //X6_DESC1
		""                                          , ; //X6_DSCSPA1
		""                                                                      , ; //X6_DSCENG1
		''           , ; //X6_DESC2
		''                  , ; //X6_DSCSPA2
		''                  , ; //X6_DSCENG2
		'000001'                 , ; //X6_CONTEUD   // BOLETO SIMPLES
		'000001'                 , ; //X6_CONTSPA
		'000001'                 , ; //X6_CONTENG
		'U'                  , ; //X6_PROPRI
		''                  , ; //X6_VALID
		''                  , ; //X6_INIT
		''                  , ; //X6_DEFPOR
		''                  , ; //X6_DEFSPA
		''                  , ; //X6_DEFENG
		''                  } ) //X6_PYME
		aAdd( aSX6, { ;
			cCodF                 , ; //X6_FIL
		'SL_TECNFS'               , ; //X6_VAR
		'C'                     , ; //X6_TIPO
		"Cd. Empresa TECH NFS  "                             , ; //X6_DESCRIC
		""                                            , ; //X6_DSCSPA
		""                                                                      , ; //X6_DSCENG
		""                                                                      , ; //X6_DESC1
		""                                          , ; //X6_DSCSPA1
		""                                                                      , ; //X6_DSCENG1
		''           , ; //X6_DESC2
		''                  , ; //X6_DSCSPA2
		''                  , ; //X6_DSCENG2
		'000002'                 , ; //X6_CONTEUD   // Boleto Simples
		'000002'                 , ; //X6_CONTSPA
		'000002'                 , ; //X6_CONTENG
		'U'                  , ; //X6_PROPRI
		''                  , ; //X6_VALID
		''                  , ; //X6_INIT
		''                  , ; //X6_DEFPOR
		''                  , ; //X6_DEFSPA
		''                  , ; //X6_DEFENG
		''                  } ) //X6_PYME
		aAdd( aSX6, { ;
			cCodF                 , ; //X6_FIL
		'SL_IMPBOL'               , ; //X6_VAR
		'C'                     , ; //X6_TIPO
		"Imprime Boleto (S/N) automaticamente"                             , ; //X6_DESCRIC
		""                                            , ; //X6_DSCSPA
		""                                                                      , ; //X6_DSCENG
		""                                                                      , ; //X6_DESC1
		""                                          , ; //X6_DSCSPA1
		""                                                                      , ; //X6_DSCENG1
		''           , ; //X6_DESC2
		''                  , ; //X6_DSCSPA2
		''                  , ; //X6_DSCENG2
		'S'                 , ; //X6_CONTEUD   // Boleto Simples
		'S'                 , ; //X6_CONTSPA
		'S'                 , ; //X6_CONTENG
		'U'                  , ; //X6_PROPRI
		''                  , ; //X6_VALID
		''                  , ; //X6_INIT
		''                  , ; //X6_DEFPOR
		''                  , ; //X6_DEFSPA
		''                  , ; //X6_DEFENG
		''                  } ) //X6_PYME
		aAdd( aSX6, { ;
			cCodF                 , ; //X6_FIL
		'SL_BSMDFT'               , ; //X6_VAR
		'C'                     , ; //X6_TIPO
		"Codigo do Modelo de Boleto "                             , ; //X6_DESCRIC
		""                                            , ; //X6_DSCSPA
		""                                                                      , ; //X6_DSCENG
		"na BS para titulo oriundo de Nota de Faturamento"                                                                , ; //X6_DESC1
		""                                          , ; //X6_DSCSPA1
		""                                                                      , ; //X6_DSCENG1
		''           , ; //X6_DESC2
		''                  , ; //X6_DSCSPA2
		''                  , ; //X6_DSCENG2
		''                 , ; //X6_CONTEUD   // Boleto Simples
		''                 , ; //X6_CONTSPA
		''                 , ; //X6_CONTENG
		'U'                  , ; //X6_PROPRI
		''                  , ; //X6_VALID
		''                  , ; //X6_INIT
		''                  , ; //X6_DEFPOR
		''                  , ; //X6_DEFSPA
		''                  , ; //X6_DEFENG
		''                  } ) //X6_PYME

		DbSkip()
	Enddo
	// oProcess:SetRegua2( Len( aSX6 ) )
	dbSelectArea( "SX6" )
	dbSetOrder( 1 )
	For nI := 1 To Len( aSX6 )
		lContinua := .F.
		lReclock  := .F.
		If !SX6->( dbSeek( PadR( aSX6[nI][1], nTamFil ) + PadR( aSX6[nI][2], nTamVar ) ) )
			lContinua := .T.
			lReclock  := .T.
			AutoGrLog( STR0099 + aSX6[nI][1] + aSX6[nI][2] + STR0100 + AllTrim( aSX6[nI][13] ) + "]" ) //"Foi incluído o parâmetro "###" Conteúdo ["
		EndIf
		If lContinua
			If !( aSX6[nI][1] $ cAlias )
				cAlias += aSX6[nI][1] + "/"
			EndIf
			RecLock( "SX6", lReclock )
			For nJ := 1 To Len( aSX6[nI] )
				If FieldPos( aEstrut[nJ] ) > 0
					FieldPut( FieldPos( aEstrut[nJ] ), aSX6[nI][nJ] )
				EndIf
			Next nJ
			dbCommit()
			MsUnLock()
		EndIf
		//oProcess:IncRegua2( STR0109 ) //"Atualizando Arquivos (SX6)..."
	Next nI
		oFont := TFont():New(,,-16,.T.,.T.,,,,,)
		TSay():New(124,15,{|| STR0109 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." },oPanel,,oFont,,,,.T.,CLR_BLUE,)// 'Envio de Cartas de Cobrança'
	AutoGrLog( CRLF + STR0060 + " SX6" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"
Return NIL
//--------------------------------------------------------------------
//## Função de processamento da gravação do SXB - Consultas Padrao
//--------------------------------------------------------------------
Static Function FSAtuSXB(oPanel as Obejct)
	Local aEstrut   := {}
	Local aSXB      := {}
	Local cAlias    := ""
	Local cMsg      := ""
	Local lTodosNao := .F.
	Local lTodosSim := .F.
	Local nI        := 0
	Local nJ        := 0
	Local nOpcA     := 0
	AutoGrLog( STR0055 + " SXB" + CRLF ) //"Ínicio da Atualização"
	aEstrut := { "XB_ALIAS"  , "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , "XB_DESCRI" , "XB_DESCSPA", "XB_DESCENG", ;
		"XB_WCONTEM", "XB_CONTEM" }
	//
	// Consulta SSPEED
	//
	aAdd( aSXB, { ;
		'SSPEED'             , ; //XB_ALIAS
	'1'                  , ; //XB_TIPO
	'01'                 , ; //XB_SEQ
	'DB'                 , ; //XB_COLUNA
	"Situação Speed Leef"             , ; //XB_DESCRI
	"Situação Speed Leef"             , ; //XB_DESCSPA
	"Situação Speed Leef"             , ; //XB_DESCENG
	''                  , ; //XB_WCONTEM
	'SX5'                 } ) //XB_CONTEM
	aAdd( aSXB, { ;
		'SSPEED'                , ; //XB_ALIAS
	'2'                  , ; //XB_TIPO
	'01'                 , ; //XB_SEQ
	'01'                 , ; //XB_COLUNA
	"Tabela + Chave"                 , ; //XB_DESCRI
	"Tabla + Clave"                     , ; //XB_DESCSPA
	"Table + Key"                     , ; //XB_DESCENG
	''                  , ; //XB_WCONTEM
	''                        } ) //XB_CONTEM
	aAdd( aSXB, { ;
		'SSPEED'                , ; //XB_ALIAS
	'4'                  , ; //XB_TIPO
	'01'                 , ; //XB_SEQ
	'01'                 , ; //XB_COLUNA
	"Chave"                             , ; //XB_DESCRI
	"Clave"                             , ; //XB_DESCSPA
	"Key"                             , ; //XB_DESCENG
	''                  , ; //XB_WCONTEM
	'X5_CHAVE'                } ) //XB_CONTEM
	aAdd( aSXB, { ;
		'SSPEED'                , ; //XB_ALIAS
	'4'                  , ; //XB_TIPO
	'01'                 , ; //XB_SEQ
	'02'                 , ; //XB_COLUNA
	"Descricao"                         , ; //XB_DESCRI
	"Descripcion"                     , ; //XB_DESCSPA
	"Description"                     , ; //XB_DESCENG
	''                  , ; //XB_WCONTEM
	'X5_DESCRI'                } ) //XB_CONTEM
	aAdd( aSXB, { ;
		'SSPEED'                , ; //XB_ALIAS
	'5'                  , ; //XB_TIPO
	'01'                 , ; //XB_SEQ
	''                     , ; //XB_COLUNA
	""                                 , ; //XB_DESCRI
	""                                 , ; //XB_DESCSPA
	""                                 , ; //XB_DESCENG
	''                  , ; //XB_WCONTEM
	'SX5->X5_CHAVE'               } ) //XB_CONTEM
	aAdd( aSXB, { ;
		'SSPEED'                , ; //XB_ALIAS
	'6'                  , ; //XB_TIPO
	'01'                 , ; //XB_SEQ
	''                     , ; //XB_COLUNA
	""                                 , ; //XB_DESCRI
	""                                 , ; //XB_DESCSPA
	""                                 , ; //XB_DESCENG
	''                  , ; //XB_WCONTEM
	'LS'                 } ) //XB_CONTEM
	// Atualizando dicionário
	// oProcess:SetRegua2( Len( aSXB ) )
	dbSelectArea( "SXB" )
	dbSetOrder( 1 )
	For nI := 1 To Len( aSXB )
		If !Empty( aSXB[nI][1] )
			If !SXB->( dbSeek( PadR( aSXB[nI][1], Len( SXB->XB_ALIAS ) ) + aSXB[nI][2] + aSXB[nI][3] + aSXB[nI][4] ) )
				If !( aSXB[nI][1] $ cAlias )
					cAlias += aSXB[nI][1] + "/"
					AutoGrLog( STR0089 + aSXB[nI][1] ) //"Foi incluída a consulta padrão "
				EndIf
				RecLock( "SXB", .T. )
				For nJ := 1 To Len( aSXB[nI] )
					If FieldPos( aEstrut[nJ] ) > 0
						FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
					EndIf
				Next nJ
				dbCommit()
				MsUnLock()
			Else
				//
				// Verifica todos os campos
				//
				For nJ := 1 To Len( aSXB[nI] )
					//
					// Se o campo estiver diferente da estrutura
					//
					If aEstrut[nJ] == SXB->( FieldName( nJ ) ) .AND. ;
							!StrTran( AllToChar( SXB->( FieldGet( nJ ) ) ), " ", "" ) == ;
							StrTran( AllToChar( aSXB[nI][nJ]            ), " ", "" )
						cMsg := STR0090 + aSXB[nI][1] + STR0066 + SXB->( FieldName( nJ ) ) + ; //"A consulta padrão "###" está com o "
						STR0067 + CRLF + ; //" com o conteúdo"
						"[" + RTrim( AllToChar( SXB->( FieldGet( nJ ) ) ) ) + "]" + CRLF + ;
							STR0091 + CRLF + ; //", e este é diferente do conteúdo"
						"[" + RTrim( AllToChar( aSXB[nI][nJ] ) ) + "]" + CRLF +;
							STR0069 //"Deseja substituir ? "
						If lTodosSim
							nOpcA := 1
						ElseIf lTodosNao
							nOpcA := 2
						Else
							nOpcA := Aviso( STR0001, cMsg, { STR0070, STR0071, STR0072, STR0073 }, 3, STR0074 ) //"ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS"###"Sim"###"Não"###"Sim p/Todos"###"Não p/Todos"###"Diferença de conteúdo - SXB"
							lTodosSim := ( nOpcA == 3 )
							lTodosNao := ( nOpcA == 4 )
							If lTodosSim
								nOpcA := 1
								lTodosSim := MsgNoYes( STR0093 + CRLF + STR0076 ) //"Foi selecionada a opção de REALIZAR TODAS alterações no SXB e NÃO MOSTRAR mais a tela de aviso."###"Confirma a ação [Sim p/Todos] ?"
							EndIf
							If lTodosNao
								nOpcA := 2
								lTodosNao := MsgNoYes( STR0094 + CRLF + STR0078 ) //"Foi selecionada a opção de NÃO REALIZAR nenhuma alteração no SXB que esteja diferente da base e NÃO MOSTRAR mais a tela de aviso."###"Confirma esta ação [Não p/Todos]?"
							EndIf
						EndIf
						If nOpcA == 1
							RecLock( "SXB", .F. )
							FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
							dbCommit()
							MsUnLock()
							If !( aSXB[nI][1] $ cAlias )
								cAlias += aSXB[nI][1] + "/"
								AutoGrLog( STR0095 + aSXB[nI][1] ) //"Foi alterada a consulta padrão "
							EndIf
						EndIf
					EndIf
				Next
			EndIf
		EndIf
		// oProcess:IncRegua2( STR0096 ) //"Atualizando Consultas Padrões (SXB)..."
	Next nI
		oFont := TFont():New(,,-16,.T.,.T.,,,,,)
		TSay():New(134,15,{|| STR0096 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." },oPanel,,oFont,,,,.T.,CLR_BLUE,)// 'Envio de Cartas de Cobrança'
	AutoGrLog( CRLF + STR0060 + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"
Return NIL
//--------------------------------------------------------------------
//# Função de processamento da gravação do SX5 - Tabelas
//--------------------------------------------------------------------
Static Function FSAtuSX5(oPanel as Object)
	Local aEstrut   := {}
	Local aSX5      := {}
	Local cAlias    := ""
	Local nI        := 0
	Local nJ        := 0
	Local nTamFil   := Len( SX5->X5_FILIAL )
	AutoGrLog( "Ínicio da Atualização SX5" + CRLF )
	aEstrut := { "X5_FILIAL", "X5_TABELA", "X5_CHAVE", "X5_DESCRI", "X5_DESCSPA", "X5_DESCENG" }
	//
	// Tabela LS
	//
	aAdd( aSX5, { ;
		'  '               , ; //X5_FILIAL
	'LS'               , ; //X5_TABELA
	'S1'               , ; //X5_CHAVE
	'SALVO'               , ; //X5_DESCRI
	'SALVO'               , ; //X5_DESCSPA
	'SALVO'               } ) //X5_DESCENG
	aAdd( aSX5, { ;
		'  '               , ; //X5_FILIAL
	'LS'               , ; //X5_TABELA
	'S2'               , ; //X5_CHAVE
	'FALHA'               , ; //X5_DESCRI
	'FALHA'               , ; //X5_DESCSPA
	'FALHA'               } ) //X5_DESCENG
	aAdd( aSX5, { ;
		'  '               , ; //X5_FILIAL
	'LS'               , ; //X5_TABELA
	'S3'               , ; //X5_CHAVE
	'EMITIDO'              , ; //X5_DESCRI
	'EMITIDO'              , ; //X5_DESCSPA
	'EMITIDO'              } ) //X5_DESCENG
	aAdd( aSX5, { ;
		'  '               , ; //X5_FILIAL
	'LS'               , ; //X5_TABELA
	'S4'               , ; //X5_CHAVE
	'REJEITADO'              , ; //X5_DESCRI
	'REJEITADO'              , ; //X5_DESCSPA
	'REJEITADO'              } ) //X5_DESCENG
	aAdd( aSX5, { ;
		'  '               , ; //X5_FILIAL
	'LS'               , ; //X5_TABELA
	'S5'               , ; //X5_CHAVE
	'REGISTRADO'             , ; //X5_DESCRI
	'REGISTRADO'             , ; //X5_DESCSPA
	'REGISTRADO'             } ) //X5_DESCENG
	aAdd( aSX5, { ;
		'  '               , ; //X5_FILIAL
	'LS'               , ; //X5_TABELA
	'S6'               , ; //X5_CHAVE
	'LIQUIDADO'              , ; //X5_DESCRI
	'LIQUIDADO'              , ; //X5_DESCSPA
	'LIQUIDADO'              } ) //X5_DESCENG
	///*
	//aAdd( aSX5, { ;
		//'  '               , ; //X5_FILIAL
	//'LS'               , ; //X5_TABELA
	//'S7'               , ; //X5_CHAVE
	//'BAIXADO'              , ; //X5_DESCRI
	//'BAIXADO'              , ; //X5_DESCSPA
	//'BAIXADO'              } ) //X5_DESCENG
   //*/
	aAdd( aSX5, { ;
		'  '               , ; //X5_FILIAL
	'LS'               , ; //X5_TABELA
	'S8'               , ; //X5_CHAVE
	'PENDENTE'              , ; //X5_DESCRI
	'PENDENTE'              , ; //X5_DESCSPA
	'PENDENTE'              } ) //X5_DESCENG
	aAdd( aSX5, { ;
		'  '               , ; //X5_FILIAL
	'LS'               , ; //X5_TABELA
	'S9'               , ; //X5_CHAVE
	'REMESSA'              , ; //X5_DESCRI
	'REMESSA'              , ; //X5_DESCSPA
	'REMESSA'              } ) //X5_DESCENG
	aAdd( aSX5, { ;
		'  '               , ; //X5_FILIAL
	'LS'               , ; //X5_TABELA
	'S10'               , ; //X5_CHAVE
	'CANCELADO'              , ; //X5_DESCRI
	'CANCELADO'              , ; //X5_DESCSPA
	'CANCELADO'              } ) //X5_DESCENG
	//
	// Atualizando dicionário
	//
//	oProcess:SetRegua2( Len( aSX5 ) )
	dbSelectArea( "SX5" )
	SX5->( dbSetOrder( 1 ) )
	oFont := TFont():New(,,-16,.T.,.T.,,,,,)
		TSay():New(144,15,{|| STR0110 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." },oPanel,,oFont,,,,.T.,CLR_BLUE,)// 'Envio de Cartas de Cobrança'
	For nI := 1 To Len( aSX5 )
		//oProcess:IncRegua2( STR0110 ) //"Atualizando tabelas..."
		If !SX5->( dbSeek( PadR( aSX5[nI][1], nTamFil ) + aSX5[nI][2] + aSX5[nI][3] ) )
			AutoGrLog( STR0111 + AllTrim( aSX5[nI][1] ) + aSX5[nI][2] + "/" + aSX5[nI][3] ) //"Item da tabela criado. Tabela "
			RecLock( "SX5", .T. )
		Else
			AutoGrLog( STR0112 + AllTrim( aSX5[nI][1] ) + aSX5[nI][2] + "/" + aSX5[nI][3] ) //"Item da tabela alterado. Tabela "
			RecLock( "SX5", .F. )
		EndIf
		For nJ := 1 To Len( aSX5[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX5[nI][nJ] )
			EndIf
		Next nJ
		MsUnLock()
		aAdd( aArqUpd, aSX5[nI][1] )
		If !( aSX5[nI][1] $ cAlias )
			cAlias += aSX5[nI][1] + "/"
		EndIf
	Next nI
	AutoGrLog( CRLF + STR0060 + " SX5" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"
Return NIL

Static Function LeLog()
	Local cRet  := ""
	Local cFile := NomeAutoLog()
	Local cAux  := ""
	FT_FUSE( cFile )
	FT_FGOTOP()
	While !FT_FEOF()
		cAux := FT_FREADLN()
		If Len( cRet ) + Len( cAux ) < 1048000
			cRet += cAux + CRLF
		Else
			cRet += CRLF
			cRet += Replicate( "=" , 128 ) + CRLF
			cRet += "Tamanho de exibição maxima do LOG alcançado." + CRLF
			cRet += "LOG Completo no arquivo " + cFile + CRLF
			cRet += Replicate( "=" , 128 ) + CRLF
			Exit
		EndIf
		FT_FSKIP()
	End
	FT_FUSE()
Return cRet

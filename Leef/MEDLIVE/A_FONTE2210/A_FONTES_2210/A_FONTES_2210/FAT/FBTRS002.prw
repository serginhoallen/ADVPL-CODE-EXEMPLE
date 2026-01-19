#INCLUDE "protheus.ch"
#INCLUDE "rwmake.ch"
#INCLUDE "fileio.ch"
#INCLUDE "topconn.ch"
#INCLUDE "Totvs.ch"
#INCLUDE 'tbiconn.ch'
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "RPTDEF.CH"
#INCLUDE "TRSINCLUDE.CH"
#INCLUDE "FWMVCDEF.CH"

#Define _X3_USADO       "€€€€€€€€€€€€€€ "
#Define _X3_USFILIAL    "€€€€€€€€€€€€€€€"
#Define _X3_RESERV      "þA"
#Define _X3_OBRIGA      "€"
#Define _X3_NAO_OBRIGA  ""
#DEFINE cCRLF  CHR(13)+ CHR(10)

/*/{Protheus.doc} FBTRS002
	Template para envio de email de cobrança
@type function
@author Everson da Costa Almeida
@since 28/11/2016
@version 1.0
@return nil, nulo
@example
(examples)
@see (links_or_references)
/*/
User Function FBTRS002( cOpcao )
	//Anotações
	/*
	
	Criar programa de cadastro para regras de envio
	
	Criar tabela
		Z00 - REGRA ENVIO COBRANÇA
		Compartilhada
		Z01 - EXCEÇÕES DE ENVIO
		Comparilhada
	Criar campos
	Criar índices

	Criar programa para criar campos e parametros
	
	*/
	local lVldCobMail := .T.
	Private lOpen   := .F.
	Private _cCrlf 	:= Chr(13)+Chr(10) //quebra de linhas para o script SQL

	Default cOpcao := "0"

	If cOpcao == "0"
		cCadastro := "Cadastro de Regras para Cobrança"
        // Assis em 08/03/23
		if lVldCobMail
			aRotina := { { "Pesquisar", "AxPesqui"      , 0, 1 },;
				{ "Visualizar"        , "U_fVisRegraE()", 0, 2 },;
				{ "Inclusão"          , "U_fCadRegraE()", 0, 3 },;
				{ "Alteração"         , "U_fAltRegraE()", 0, 4 },;
				{ "Exclusão"          , "U_fExcRegraE()", 0, 5 },;
				{ "Força envio manual", "U_FBTRSA02()", 0, 2 }}
		else
			aRotina := { { "Pesquisar", "AxPesqui"      , 0, 1 },;
				{ "Visualizar"        , "U_fVisRegraE()", 0, 2 },;
				{ "Inclusão"          , "U_fCadRegraE()", 0, 3 },;
				{ "Alteração"         , "U_fAltRegraE()", 0, 4 },;
				{ "Exclusão"          , "U_fExcRegraE()", 0, 5 }}
		endif

		mBrowse( 6, 1, 22, 75, "Z00" )

		Return

	Elseif cOpcao == "1"

		If MsgYesNo( "Deseja efetuar a atualizacao do Dicionario? Esta rotina deve ser utilizada em modo exclusivo !", "Atenção" )

			Processa( {|lEnd| fUPDate() }, "Processando", "Aguarde, processando preparacao dos arquivos", .F. )

		Endif

	Endif

Return

User Function fCadRegraE()

	Local aSize    := {}
	Local aPosObj  := {}
	Local aObjects := {}
	Local AYESFIELDS := {}
	Local oFont14	:= TFont():New( "Arial",,14,,.F.,,,,,.F. )

	Private _oDlg

	Private _oPanel1
	Private _oPanel2

	Private _oGet0
	Private _oSay0
	Private _oGet1
	Private _oSay1
	Private _oGet2
	Private _oSay2
	Private _oGet3
	Private _oSay3
	Private _oGet4
	Private _oSay4
	Private _oGet5
	Private _oSay5
	Private _oGet6
	Private _oSay6
	Private _oSay7
	Private _oGet8
	Private _oSay8
	Private _oCheck1
	Private _oCheck2
	Private _oCheck3
	Private _oCheck4
	Private _oCheck5
	Private _lChk1 := .F.
	Private _lChk2 := .F.
	Private _lChk3 := .F.
	Private _lChk4 := .F.
	Private _lChk5 := .F.


	Private _aColsGrid := {}
	Private _aHeadGrid := {}

	Private _nDiasVenc  := Val(StrZero(0,TamSX3('Z00_FATOR')[1]))
	Private _cAssunto   := Space(TamSX3('Z00_ASSUNT')[1])
	Private _cCodReg	:= Space(TamSX3('Z00_CODIGO')[1])
	Private _cTexto		:= Space(TamSX3('Z00_TEXTO')[1])
	Private _cCopia		:= Space(TamSX3('Z00_COPIA1')[1])
	Private _cBoleto	:= Space(TamSX3('Z00_BOLETO')[1])
	Private _cAtivo		:= Space(TamSX3('Z00_ATIVO')[1])
	Private _cSegmento  := Space(TamSX3('Z00_SEGMEN')[1])


	aSize := MsAdvSize(.T.)
	aInfo := {aSize[1],aSize[2],aSize[3],aSize[4],3,5}

	/*1-weidth,2-height*/
	aADD( aObjects, { 		200, 	 200, .T., .T. } )
	aADD( aObjects, { 		200, 	 200, .T., .T. } )

	aYesFields := {"Z01_CLIENT","Z01_LOJA","Z01_NOME","Z01_PESSOA","Z01_CGC","Z01_CIDADE","Z01_UF"}
	aYesAlter  := {"Z01_CLIENT"}


	aPosObj := MsObjSize( aInfo, aObjects,.T.)

	_aHeadGrid := U_GeraHead("Z01", .T.,,aYesFields,.T.)

	//Janela Principal
	_oDlg := TDialog():New(aSize[7],0,aSize[6],aSize[5], "Cadastro de Regras de Envio de E-mail:",,,,,CLR_WHITE,,,,.T.)

	//painel1 e objetos
	_oPanel1 := TPanel():New(aPosObj[1,1],aPosObj[1,2],"",_oDlg,,.F.,.F.,,,aPosObj[1,4],aPosObj[1,3],.F.,.F.)

	_oSay0 := TSay():New(002,002,{|| "Código Regra:" },_oPanel1,,oFont14,,,,.T.,CLR_BLACK,CLR_WHITE,100,010)
	_oGet0 := TGet():New(000,040,{|u| iif( Pcount( )>0,_cCodReg:=u, _cCodReg )},_oPanel1,040,010,x3Picture("Z00_CODIGO"),{||!Vazio() .AND. fValCabec('1') },0,CLR_WHITE,,.F.,,.T.,,.F.,{|| .T.},.F.,.F.,{||.T. },.F.,.F.,"","_cCodReg",,,, )

	_oSay1 := TSay():New(002,095,{|| "Vencimento:" },_oPanel1,,oFont14,,,,.T.,CLR_BLACK,CLR_WHITE,100,010)
	_oGet1 := TGet():New(000,130,{|u| iif( Pcount( )>0,_nDiasVenc:=u, _nDiasVenc )},_oPanel1,040,010,x3Picture("Z00_FATOR"),{||!Vazio() },0,CLR_WHITE,,.F.,,.T.,,.F.,{|| .T.},.F.,.F.,{||.T. },.F.,.F.,"","_nDiasVenc",,,, )

	_oSay2 := TSay():New(002,180,{|| "Assunto:" },_oPanel1,,oFont14,,,,.T.,CLR_BLACK,CLR_WHITE,100,010)
	_oGet2 := TGet():New(000,205,{|u| iif( Pcount( )>0,_cAssunto:=u, _cAssunto )},_oPanel1,160,010,x3Picture("Z00_ASSUNT"),{||!Vazio() },0,CLR_WHITE,,.F.,,.T.,,.F.,{|| .T.},.F.,.F.,{||.T. },.F.,.F.,"","_cAssunto",,,, )

	_oSay3 := TSay():New(035,002,{|| "Texto:" },_oPanel1,,oFont14,,,,.T.,CLR_BLACK,CLR_WHITE,100,010)
	_oGet3 := tMultiget():new(033,020,{| u | if( pCount() > 0, _cTExto := u, _cTExto )},_oPanel1,400,92,,,,,,.T.)

	aItems:= {"Não","Sim"}
	_oSay4 := TSay():New(002,395,{|| "Copia:" },_oPanel1,,oFont14,,,,.T.,CLR_BLACK,CLR_WHITE,100,010)
	_cCopia := aItems[1]
	_oGet4 := TComboBox():New(000,415,{|u|if(PCount()>0,_cCopia:=u,_cCopia)},aItems,040,20,_oPanel1,,{|| },,,,.T.,,,,,,,,,'_cCopia')

	_oSay5 := TSay():New(002,460,{|| "Boleto:" },_oPanel1,,oFont14,,,,.T.,CLR_BLACK,CLR_WHITE,100,010)
	_cBoleto := aItems[1]
	_oGet5 := TComboBox():New(000,480,{|u|if(PCount()>0,_cBoleto:=u,_cBoleto)},aItems,040,20,_oPanel1,,{|| },,,,.T.,,,,,,,,,'_cBoleto')

	_oSay6 := TSay():New(002,525,{|| "Ativo:" },_oPanel1,,oFont14,,,,.T.,CLR_BLACK,CLR_WHITE,100,010)
	_cAtivo := aItems[1]
	_oGet6 := TComboBox():New(000,540,{|u|if(PCount()>0,_cAtivo:=u,_cAtivo)},aItems,040,20,_oPanel1,,{|| },,,,.T.,,,,,,,,,'_cAtivo')

	ItemsSeg := {"Ambos","Público","Privado"}
	_oSay8 := TSay():New(002,585,{|| "Segmento:" },_oPanel1,,oFont14,,,,.T.,CLR_BLACK,CLR_WHITE,100,010)
	_cSegmento := ItemsSeg[1]
	_oGet8 := TComboBox():New(000,615,{|u|if(PCount()>0,_cSegmento:=u,_cSegmento)},ItemsSeg,040,20,_oPanel1,,{|| },,,,.T.,,,,,,,,,'_cSegmento')


	_oSay7   := TSay():New(020,002,{|| "Enviar a Regra:" },_oPanel1,,oFont14,,,,.T.,CLR_BLACK,CLR_WHITE,100,010)

	_oCheck1 := TCheckBox():New(020,045,'Segunda-Feira',{|| _lChk1 },_oPanel1,100,210,,{|| _lChk1 := !_lChk1} ,,,,,,.T.,,,)
	_oCheck2 := TCheckBox():New(020,095,'Terça-Feira'  ,{|| _lChk2 },_oPanel1,100,210,,{|| _lChk2 := !_lChk2} ,,,,,,.T.,,,)
	_oCheck3 := TCheckBox():New(020,140,'Quarta-Feira' ,{|| _lChk3 },_oPanel1,100,210,,{|| _lChk3 := !_lChk3} ,,,,,,.T.,,,)
	_oCheck4 := TCheckBox():New(020,185,'Quinta-Feira' ,{|| _lChk4 },_oPanel1,100,210,,{|| _lChk4 := !_lChk4} ,,,,,,.T.,,,)
	_oCheck5 :=	TCheckBox():New(020,230,'Sexta-Feira'  ,{|| _lChk5 },_oPanel1,100,210,,{|| _lChk5 := !_lChk5} ,,,,,,.T.,,,)

	//Painel2 e Grid
	_oPanel2 := TPanel():New(aPosObj[2,1],aPosObj[2,2],"",_oDlg,,.F.,.F.,,,aPosObj[2,4],aPosObj[2,3],.F.,.F.)
	_oGrid	:= MsNewGetDados():New(03,aPosObj[2,2]-2,aPosObj[2,3]-135,aPosObj[2,4],GD_INSERT + GD_UPDATE + GD_DELETE,"U_FBVALID01('1')",;
		"AllwaysTrue()",,aYesAlter,/*freeze*/,,/**/,/*superdel*/,/*delok*/,_oPanel2,_aHeadGrid,_aColsGrid,{|| /*fChange()*/ })

	//objeto EnchoiceBar	//botão de confirmação	//botão de cancelamento
	_oDlg:Activate(,,,.T.,{|| },,{|| EnchoiceBar(_oDlg,		{|| IIF(U_FBVALID01('2'), fConfRegra('1') ,.F.) },	{|| (_oDlg:End())},		,,)})


Return


//Rotina para alteração de regras
User Function fAltRegraE()

	Local aInfo  := {}


	cQuery := ""
	cQuery += "SELECT * FROM " + RetSqlName("Z00") +" Z00 "
	cQuery += " WHERE Z00.D_E_L_E_T_ <> '*' "
	cQuery += " AND Z00_FILIAL = '" + Z00->Z00_FILIAL + "' "
	cQuery += " AND Z00_CODIGO = '" + Z00->Z00_CODIGO + "' "



	aInfo := aClone(U_Qry2Array(cQuery))

	//U_ShowArray(aInfo)

	If ValType(aInfo) == "A" .AND. Len(aInfo) > 0
		fMontAlt(aInfo,.T.)
	EndIf


Return

User Function fVisRegraE()

	Local aInfo  := {}


	cQuery := ""
	cQuery += "SELECT * FROM " + RetSqlName("Z00") +" Z00 "
	cQuery += " WHERE Z00.D_E_L_E_T_ <> '*' "
	cQuery += " AND Z00_FILIAL = '" + Z00->Z00_FILIAL + "' "
	cQuery += " AND Z00_CODIGO = '" + Z00->Z00_CODIGO + "' "



	aInfo := aClone(U_Qry2Array(cQuery))

	//U_ShowArray(aInfo)

	If ValType(aInfo) == "A" .AND. Len(aInfo) > 0
		fMontAlt(aInfo,.F.)
	EndIf


Return

Static Function fMontAlt(aInfo,lTipo)
	local ni
	Local aSize    := {}
	Local aPosObj  := {}
	Local aObjects := {}
	Local aDias    := {}
	Local AYESFIELDS := {}
	Local oFont14	:= TFont():New( "Arial",,14,,.F.,,,,,.F. )
	Local cCodCtrl := ""

	Private _oDlg

	Private _oPanel1
	Private _oPanel2

	Private _oGet0
	Private _oSay0
	Private _oGet1
	Private _oSay1
	Private _oGet2
	Private _oSay2
	Private _oGet3
	Private _oSay3
	Private _oGet4
	Private _oSay4
	Private _oGet5
	Private _oSay5
	Private _oGet6
	Private _oSay6
	Private _oSay7
	Private _oGet8
	Private _oSay8
	Private _oCheck1
	Private _oCheck2
	Private _oCheck3
	Private _oCheck4
	Private _oCheck5
	Private _lChk1 := .F.
	Private _lChk2 := .F.
	Private _lChk3 := .F.
	Private _lChk4 := .F.
	Private _lChk5 := .F.

	Private _aColsGrid := {}
	Private _aHeadGrid := {}

	Private _cCodReg	:= aInfo[1,2]
	Private _nDiasVenc  := aInfo[1,3]
	Private _cAssunto   := aInfo[1,4]
	Private _cTexto
	Private _cCopia		:= aInfo[1,5]
	Private _cBoleto	:= aInfo[1,6]
	Private _cAtivo		:= aInfo[1,7]
	Private _cSegmento	:= aInfo[1,10]

	If (Empty(_cSegmento))
		_cSegmento := "Ambos"
	EndIf

	Z00->(dbSetOrder(1))
	Z00->(MsSeek(xFilial("Z00")+_cCodReg))

	aDias := StrToKarr(Z00->Z00_DIASEM, ' ')

	For nI:= 1 to len(aDias)

		Do case
		Case Alltrim(aDias[nI])== "Segunda-Feira"
			_lChk1  := .T.
		Case Alltrim(aDias[nI])== "Terça-Feira"
			_lChk2 := .T.
		Case Alltrim(aDias[nI])=="Quarta-Feira"
			_lChk3 := .T.
		Case Alltrim(aDias[nI])== "Quinta-Feira"
			_lChk4  := .T.
		Case Alltrim(aDias[nI])== "Sexta-Feira"
			_lChk5  := .T.
		EndCase

	Next nI

	_cTexto  := MSMM(Z00->Z00_TEXTO)

	If _cCopia == '1'
		_cCopia := 'Sim'
	Else
		_cCopia := 'Não'
	EndIf

	If _cBoleto == '1'
		_cBoleto := 'Sim'
	Else
		_cBoleto := 'Não'
	EndIf

	If _cAtivo == '1'
		_cAtivo := 'Sim'
	Else
		_cAtivo := 'Não'
	EndIf


	aSize := MsAdvSize(.T.)
	aInfo := {aSize[1],aSize[2],aSize[3],aSize[4],3,5}

	/*1-weidth,2-height*/
	aADD( aObjects, { 		200, 	 200, .T., .T. } )
	aADD( aObjects, { 		200, 	 200, .T., .T. } )

	aYesFields := {"Z01_CLIENT","Z01_LOJA","Z01_NOME","Z01_PESSOA","Z01_CGC","Z01_CIDADE","Z01_UF"}

	If lTipo
		aYesAlter  := {"Z01_CLIENT"}
	Else
		aYesAlter  := {}
	EndIf

	aPosObj := MsObjSize( aInfo, aObjects,.T.)

	_aHeadGrid := U_GeraHead("Z01", .T.,,aYesFields,.T.)
	SA1->(dbSetOrder(1))

	Z01->(dbSetOrder(1))
	If Z01->(MsSeek(xfilial('Z01')+_cCodReg))

		cFilCtrl := Z01->Z01_FILIAL
		cCodCtrl := Z01->Z01_CODIGO

		While Z01->Z01_FILIAL == cFilCtrl .AND. Z01->Z01_CODIGO == cCodCtrl
			SA1->(MsSeek(xFilial("SA1")+Z01->Z01_CLIENT+Z01->Z01_LOJA))
			AADD(_aColsGrid,{Z01->Z01_CLIENT,Z01->Z01_LOJA,SA1->A1_NOME,SA1->A1_PESSOA,SA1->A1_CGC,SA1->A1_MUN,SA1->A1_EST,.F.})
			Z01->(DbSkip())
		End
	Else
		_aColsGrid  := {}
	EndIf

	If lTipo
		cMCodReg := "{|u| _cCodReg}"
		cMVenReg := "{|u| iif( Pcount( )>0,_nDiasVenc:=u, _nDiasVenc )}"
		cMAssReg := "{|u| iif( Pcount( )>0,_cAssunto:=u, _cAssunto )}"
		cMTexReg := "{|u| iif( Pcount( )>0,_cTExto:=u, _cTExto )}"
		cMCopReg := "{|u| iif( Pcount( )>0,_cCopia:=u, _cCopia )}"
		cMBolReg := "{|u| iif( Pcount( )>0,_cBoleto:=u, _cBoleto )}"
		cMAtvReg := "{|u| iif( Pcount( )>0,_cAtivo:=u, _cAtivo )}"
	Else
		cMCodReg := "{|u| _cCodReg}"
		cMVenReg := "{|u| _nDiasVenc}"
		cMAssReg := "{|u| _cAssunto}"
		cMTexReg := "{|u| _cTExto}"
		cMCopReg := "{|u| _cCopia}"
		cMBolReg := "{|u| _cBoleto}"
		cMAtvReg := "{|u| _cAtivo}"
	EndIf

	//Janela Principal
	_oDlg := TDialog():New(aSize[7],0,aSize[6],aSize[5], "Cadastro de Regras de Envio de E-mail:",,,,,CLR_WHITE,,,,.T.)

	//painel1 e objetos
	_oPanel1 := TPanel():New(aPosObj[1,1],aPosObj[1,2],"",_oDlg,,.F.,.F.,,,aPosObj[1,4],aPosObj[1,3],.F.,.F.)

	_oSay0 := TSay():New(002,002,{|| "Código Regra:" },_oPanel1,,oFont14,,,,.T.,CLR_BLACK,CLR_WHITE,100,010)
	_oGet0 := TGet():New(000,040,&(cMCodReg),_oPanel1,040,010,x3Picture("Z00_CODIGO"),{|| },0,CLR_WHITE,,.F.,,.T.,,.F.,{|| .F.},.F.,.F.,{||.F. },.T.,.F.,"","_cCodReg",,,, )

	_oSay1 := TSay():New(002,095,{|| "Vencimento:" },_oPanel1,,oFont14,,,,.T.,CLR_BLACK,CLR_WHITE,100,010)
	_oGet1 := TGet():New(000,130,&(cMVenReg),_oPanel1,040,010,x3Picture("Z00_FATOR"),{||!Vazio() },0,CLR_WHITE,,.F.,,.T.,,.F.,{|| lTipo},.F.,.F.,{||lTipo },!lTipo,.F.,"","_nDiasVenc",,,, )

	_oSay2 := TSay():New(002,180,{|| "Assunto:" },_oPanel1,,oFont14,,,,.T.,CLR_BLACK,CLR_WHITE,100,010)
	_oGet2 := TGet():New(000,205,&(cMAssReg),_oPanel1,160,010,x3Picture("Z00_ASSUNT"),{||!Vazio() },0,CLR_WHITE,,.F.,,.T.,,.F.,{|| lTipo},.F.,.F.,{||lTipo },!lTipo,.F.,"","_cAssunto",,,, )

	_oSay3 := TSay():New(035,002,{|| "Texto:" },_oPanel1,,oFont14,,,,.T.,CLR_BLACK,CLR_WHITE,100,010)
	_oGet3 := tMultiget():new(033,020,&(cMTexReg),_oPanel1,400,92,,,,,,.T.,,,{||lTipo},,,!lTipo)

	aItems:= {"Não","Sim"}
	_oSay4 := TSay():New(002,395,{|| "Copia:" },_oPanel1,,oFont14,,,,.T.,CLR_BLACK,CLR_WHITE,100,010)
	_oGet4 := TComboBox():New(000,415,&(cMCopReg),aItems,040,20,_oPanel1,,{|| },,,,.T.,,,,{||lTipo},,,,,'_cCopia')

	_oSay5 := TSay():New(002,460,{|| "Boleto:" },_oPanel1,,oFont14,,,,.T.,CLR_BLACK,CLR_WHITE,100,010)
	_oGet5 := TComboBox():New(000,480,&(cMBolReg),aItems,040,20,_oPanel1,,{|| },,,,.T.,,,,{||lTipo},,,,,'_cBoleto')

	_oSay6 := TSay():New(002,525,{|| "Ativo:" },_oPanel1,,oFont14,,,,.T.,CLR_BLACK,CLR_WHITE,100,010)
	_oGet6 := TComboBox():New(000,540,&(cMAtvReg),aItems,040,20,_oPanel1,,{|| },,,,.T.,,,,{||lTipo},,,,,'_cAtivo')

	aItemsSeg := {"Ambos","Público","Privado"}
	_oSay8 := TSay():New(002,585,{|| "Segmento:" },_oPanel1,,oFont14,,,,.T.,CLR_BLACK,CLR_WHITE,100,010)
	_oGet8 := TComboBox():New(000,615,{|u|if(PCount()>0,_cSegmento:=u,_cSegmento)},aItemsSeg,040,20,_oPanel1,,{|| },,,,.T.,,,,,,,,,'_cSegmento')

	_oSay7   := TSay():New(020,002,{|| "Enviar a Regra:" },_oPanel1,,oFont14,,,,.T.,CLR_BLACK,CLR_WHITE,100,010)

	_oCheck1 := TCheckBox():New(020,045,'Segunda-Feira',{|| _lChk1 },_oPanel1,100,210,,{|| _lChk1 := !_lChk1  } ,,,,,,.T.,,,)
	_oCheck2 := TCheckBox():New(020,095,'Terça-Feira'  ,{|| _lChk2 },_oPanel1,100,210,,{|| _lChk2 := !_lChk2  } ,,,,,,.T.,,,)
	_oCheck3 := TCheckBox():New(020,140,'Quarta-Feira' ,{|| _lChk3 },_oPanel1,100,210,,{|| _lChk3 := !_lChk3  } ,,,,,,.T.,,,)
	_oCheck4 := TCheckBox():New(020,185,'Quinta-Feira' ,{|| _lChk4 },_oPanel1,100,210,,{|| _lChk4 := !_lChk4  } ,,,,,,.T.,,,)
	_oCheck5 :=	TCheckBox():New(020,230,'Sexta-Feira'  ,{|| _lChk5 },_oPanel1,100,210,,{|| _lChk5 := !_lChk5  } ,,,,,,.T.,,,)


	//Painel2 e Grid
	_oPanel2 := TPanel():New(aPosObj[2,1],aPosObj[2,2],"",_oDlg,,.F.,.F.,,,aPosObj[2,4],aPosObj[2,3],.F.,.F.)
	If lTipo
		_oGrid	:= MsNewGetDados():New(03,aPosObj[2,2]-2,aPosObj[2,3]-135,aPosObj[2,4],GD_INSERT + GD_UPDATE + GD_DELETE,"U_FBVALID01('1')",;
			"AllwaysTrue()",,aYesAlter,/*freeze*/,,/**/,/*superdel*/,/*delok*/,_oPanel2,_aHeadGrid,_aColsGrid,{|| /*fChange()*/ })
	Else
		_oGrid	:= MsNewGetDados():New(03,aPosObj[2,2]-2,aPosObj[2,3]-135,aPosObj[2,4],,"U_FBVALID01('1')",;
			"AllwaysTrue()",,aYesAlter,/*freeze*/,,/**/,/*superdel*/,/*delok*/,_oPanel2,_aHeadGrid,_aColsGrid,{|| /*fChange()*/ })
	EndIf


	//objeto EnchoiceBar	//botão de confirmação	//botão de cancelamento
	_oDlg:Activate(,,,.T.,{|| },,{|| EnchoiceBar(_oDlg,		{|| IIF(U_FBVALID01('2'), fConfRegra('2') ,.F.) },	{|| (_oDlg:End())},		,,)})


Return



// Função para deletar a Regra cadastrada.
User Function fExcRegraE()

	Local aInfo  := {}


	cQuery := ""
	cQuery += "SELECT * FROM " + RetSqlName("Z00") +" Z00 "
	cQuery += " WHERE Z00.D_E_L_E_T_ <> '*' "
	cQuery += " AND Z00_FILIAL = '" + Z00->Z00_FILIAL + "' "
	cQuery += " AND Z00_CODIGO = '" + Z00->Z00_CODIGO + "' "

	aInfo := aClone(U_Qry2Array(cQuery))

	If ValType(aInfo) == "A" .AND. Len(aInfo) > 0
		If MsgYesNo( "Deseja realmente excluir a regra: " + Z00->Z00_CODIGO + " ?", "Atenção" )

			Z00->(dbSetOrder(1))
			If Z00->(MsSeek(xFilial('Z00')+Z00->Z00_CODIGO))
				Reclock("Z00", .F.)
				Dbdelete()
				Msunlock()
			EndIf

			Z01->(dbSetOrder(1))
			Z01->(dbGoTop())
			If Z01->(MsSeek(xFilial('Z01')+Z01_CODIGO))
				cCodCtrl := Z01->Z01_CODIGO
				cFilCtrl := xFilial('Z01')
				While Z01->Z01_FILIAL == cFilCtrl .AND. Z01->Z01_CODIGO == cCodCtrl
					Reclock("Z01", .F.)
					Dbdelete()
					Msunlock()
					Z01->(dbSkip())
				End
			EndIf
		EndIf
	EndIf


Return

//Validação cabeçalho Cadastro de regras
Static Function fValCabec(cTipo)

	Local lRet := .T.

	Z00->(dbSetOrder(1))

	If cTipo == '1'
		If Z00->(MsSeek(xFilial('Z00')+_cCodReg))
			lRet := .F.
			MsgAlert('Já existe uma regra cadastrada com esse código, favor alterar!' )
		EndIf
	EndIf


Return lRet


//Validação da linha do Grid de exceções do cadastro de regras.
User Function FBVALID01(cTipo)
	local _ni
	local _nj
	Local lRet := .T.

	If cTipo == '1'
		For _nI := 1 to Len(_oGrid:aCols)
			If !_oGrid:aCols[_nI,8] .AND. n <> _nI .AND. _oGrid:aCols[_nI,1] + _oGrid:aCols[_nI,2] == GdFieldGet("Z01_CLIENT") +GdFieldGet("Z01_LOJA")
				lRet := .F.
			EndIf
		Next
	Else


		For _nI := 1 to Len(_oGrid:aCols)
			For _nJ := 1 to Len(_oGrid:aCols)
				If !_oGrid:aCols[_nI,8] .AND. !_oGrid:aCols[_nJ,8] .AND. _nI <> _nJ .AND. _oGrid:aCols[_nI,1] + _oGrid:aCols[_nI,2] == _oGrid:aCols[_nJ,1] + _oGrid:aCols[_nJ,2]
					lRet := .F.
				EndIf
			Next
		Next
	EndIf

	If !lRet
		MsgAlert('Atenção! Esse cliente já consta cadastrado nessa regra.')
	EndIf

Return lRet


//Confirmação do cadastro de regras.
Static Function fConfRegra(cMetodo)
	local _ni
	Local cDias := ""

	If cMetodo == '1'
		RecLock("Z00", .T.)
	ElseIf cMetodo == '2'
		RecLock("Z00", .F.)
	EndIf

	If _lChk1
		cDias += " Segunda-Feira"
	EndIf

	If _lChk2
		cDias += " Terça-Feira"
	EndIf

	If _lChk3
		cDias += " Quarta-Feira"
	EndIf

	If _lChk4
		cDias += " Quinta-Feira"
	EndIf

	If _lChk5
		cDias += " Sexta-Feira"
	EndIf

	Z00->Z00_FILIAL := xFilial("Z00")
	Z00->Z00_CODIGO := _cCodReg
	Z00->Z00_FATOR	:= _nDiasVenc
	Z00->Z00_ASSUNTO:= _cAssunto
	Z00->Z00_DIASEM	:= cDias
	Z00->Z00_SEGMEN := _cSegmento

	If _cCopia == 'Sim'
		Z00->Z00_COPIA1	:= '1'
	Else
		Z00->Z00_COPIA1	:= '0'
	EndIf

	If _cBoleto == 'Sim'
		Z00->Z00_BOLETO	:= '1'
	Else
		Z00->Z00_BOLETO	:= '0'
	EndIf

	If _cAtivo == 'Sim'
		Z00->Z00_ATIVO	:= '1'
	Else
		Z00->Z00_ATIVO	:= '0'
	EndIf

	MsUnlock()
	Z00->(MsSeek(xFilial("Z00")+_cCodReg))
	MSMM(/*cChave  */,/*nTam */,/*nLin */ ,/*cString */_cTexto, /*nOpc*/ 1,;
		 /*nTamSize*/,/*lWrap*/ ,/*cAlias*/ 'Z00',/*cCpoChave*/ 'Z00_TEXTO')


	Z01->(dbSetOrder(1))
	Z01->(dbGoTop())
	If Z01->(MsSeek(xFilial('Z01')+_cCodReg))
		cCodCtrl := Z01->Z01_CODIGO
		cFilCtrl := xFilial('Z01')
		While Z01->Z01_FILIAL == cFilCtrl .AND. Z01->Z01_CODIGO == cCodCtrl
			Reclock("Z01", .F.)
			Dbdelete()
			Msunlock()
			Z01->(dbSkip())
		End
	EndIf

	For _nI := 1 to Len(_oGrid:aCols)
		If !_oGrid:aCols[_nI,8]
			RecLock("Z01", .T.)
			Z01->Z01_FILIAL	:= xFilial('Z01')
			Z01->Z01_CODIGO	:= _cCodReg
			Z01->Z01_CLIENT	:= _oGrid:aCols[_nI,1]
			Z01->Z01_LOJA	:= _oGrid:aCols[_nI,2]
			MsUnlock()
		EndIf
	Next
	//MsgInfo("Regra cadastrada com sucesso!")
	_oDlg:End()

Return

/*/{Protheus.doc} fUPDate
	Cria as tabelas e campos para cadastro de regras 
@type function
@author Everson
@since 29/11/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
Static Function fUPDate()
	Local aRecnoSM0 := {}
	Local cFile := ""
	Local cMask := "Arquivos Texto (*.TXT) |*.txt|"
	Local nI := 0
	Local nX := 0
	Local lOpen := .F.
	Local cTexto := "Após cuncluir a atualização do dicionário de dados, é necessário que" + CRLF
	Local cTexto += "seja efetuada a inclusão do programa FBBOLTRS no MENU.			    " + CRLF

	Private aArqUpd := {}


	ProcRegua(6)
	IncProc( "Verificando integridade dos dicionarios...." )

	If MyOpenSM0() //verifica se está em modo exclusivo
		dbSelectArea( "SM0" )
		SM0->( DbGotop() )

		While !SM0->( EOF() )

			If aScan( aRecnoSM0, {|x| x[2] == SM0->M0_CODIGO } ) == 0

				AADD( aRecnoSM0, { SM0->( RECNO() ), SM0->M0_CODIGO } )

			EndIf

			SM0->( dbSkip() )

		End
		For nI := 1 To Len( aRecnoSM0 )

			SM0->( dbGoTo( aRecnoSM0[nI][01] ) )
			RpcSetType( 2 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )
			RpcClearEnv()
			If !( lOpen := MyOpenSM0() )

				Exit

			EndIf

		Next nI
		If lOpen

			For nI := 1 To Len( aRecnoSM0 )

				SM0->( dbGoto( aRecnoSM0[nI][01] ) )

				RpcSetType( 2 )
				RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

				cTexto += Replicate( "-", 128 ) + CRLF
				cTexto += "Empresa : " + SM0->M0_CODIGO + SM0->M0_NOME + CRLF

				IncProc( "Analisando Dicionario de Arquivos..." )
				cTexto += UPAtuSX2()

				IncProc( "Atualizando Dicionario de Campos..." )
				cTexto += UPAtuSX3()

				IncProc("Analisando indices...")
				cTexto += UPAtuSIX()

				IncProc( "Analisando consultas..." )
				//AjustaSxb()

				IncProc( "Analisando Parametros..." )
				//cTexto += UPAtuSX6()

				__SetX31Mode( .F. )

				For nX := 1 To Len( aArqUpd )

					IncProc("Atualizando estruturas. Aguarde... [ " + aArqUpd[nx] + " ] ")

					If Select( aArqUpd[nx] ) > 0

						dbSelectArea( aArqUpd[nx] )
						dbCloseArea()

					EndIf

					X31UpdTable( aArqUpd[nx] )
					If __GetX31Error()

						//conout( __GetX31Trace() )

						Aviso( "Atencao!", "Ocorreu um erro desconhecido durante a atualizacao da tabela : " + aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela.", { "Continuar" }, 2 )

						cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : " + aArqUpd[nx] + CRLF

					EndIf

				Next nX

				RpcClearEnv()

				If lOpen := MyOpenSM0()

					Exit

				EndIf

			Next nI

			If lOpen

				cTexto := "Log da atualizacao " + CRLF + cTexto

				__cFileLog := MemoWrite( Criatrab( , .F. ) + ".LOG", cTexto )

				DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15

				DEFINE MSDIALOG oDlg TITLE "Atualizacao concluida." From 3,0 to 340,417 PIXEL

				@ 5,5 GET oMemo VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL

				oMemo:bRClicked := {||AllwaysTrue()}
				oMemo:oFont:=oFont

				DEFINE SBUTTON FROM 153,175 TYPE 1  ACTION oDlg:End() ENABLE OF oDlg PIXEL
				DEFINE SBUTTON FROM 153,145 TYPE 13 ACTION ( cFile := cGetFile( cMask, "" ), Iif( cFile = "", .T., MemoWrite( cFile, cTexto ) ) ) ENABLE OF oDlg PIXEL

				ACTIVATE MSDIALOG oDlg CENTER

			EndIf

		EndIf

	EndIf

Return

Static Function UPAtuSX2()
	Local aSX2    := {}
	Local aEstrut := {}
	Local nI      := 0
	Local nJ      := 0
	Local cTexto  := ""
	Local lSX2    := .F.
	Local cAlias  := ""
	Local cNome	:= ""

	aEstrut := {;
		"X2_CHAVE",;
		"X2_PATH",;
		"X2_ARQUIVO",;
		"X2_NOME",;
		"X2_NOMESPA",;
		"X2_NOMEENG",;
		"X2_ROTINA",;
		"X2_MODO",;
		"X2_MODOUN",;
		"X2_MODOEMP",;
		"X2_DELET",;
		"X2_TTS",;
		"X2_UNICO",;
		"X2_PYME",;
		"X2_MODULO",;
		"X2_DISPLAY",;
		"X2_SYSOBJ",;
		"X2_USROBJ";
		}

	//Z00
	AADD( aSX2, {;
		"Z00" /*X2_CHAVE*/,;
		"" /*X2_PATH*/,;
		"Z00" + SM0->M0_CODIGO + "0" /*X2_ARQUIVO*/,;
		"REGRAS ENVIO COBRANCA" /*X2_NOME*/,;
		"REGRAS ENVIO COBRANCA" /*X2_NOMESPA*/,;
		"REGRAS ENVIO COBRANCA" /*X2_NOMEENG*/,;
		"" /*X2_ROTINA*/,;
		"C" /*X2_MODO*/,;
		"C" /*X2_MODOUN*/,;
		"C" /*X2_MODOEMP*/,;
		0 /*X2_DELET*/,;
		"" /*X2_TTS*/,;
		"" /*X2_UNICO*/,;
		"" /*X2_PYME*/,;
		0 /*X2_MODULO*/,;
		"" /*X2_DISPLAY*/,;
		"" /*X2_SYSOBJ*/,;
		"" /*X2_USROBJ*/;
		} )

	//Z01
	AADD( aSX2, {;
		"Z01" /*X2_CHAVE*/,;
		"" /*X2_PATH*/,;
		"Z01990" /*X2_ARQUIVO*/,; //será tratado durante a inclusão no banco
	"EXCECOES DE ENVIO" /*X2_NOME*/,;
		"EXCECOES DE ENVIO" /*X2_NOMESPA*/,;
		"EXCECOES DE ENVIO" /*X2_NOMEENG*/,;
		"" /*X2_ROTINA*/,;
		"C" /*X2_MODO*/,;
		"C" /*X2_MODOUN*/,;
		"C" /*X2_MODOEMP*/,;
		0 /*X2_DELET*/,;
		"" /*X2_TTS*/,;
		"" /*X2_UNICO*/,;
		"" /*X2_PYME*/,;
		0 /*X2_MODULO*/,;
		"" /*X2_DISPLAY*/,;
		"" /*X2_SYSOBJ*/,;
		"" /*X2_USROBJ*/;
		} )


	ProcRegua( Len( aSX2 ) )

	dbSelectArea( "SX2" )
	SX2->( dbSetOrder( 1 ) )

	cNome := cEmpAnt + "0"

	For nI := 1 To Len( aSX2 )

		If !Empty( aSX2[nI][1] )

			If !SX2->( MsSeek( aSX2[nI][1] ) )

				lSX2 := .T.

				If !( aSX2[nI][1] $ cAlias )

					cAlias += aSX2[nI][1] + "/"

				EndIf

				RecLock( "SX2", .T. )

				For nJ := 1 To Len( aSX2[nI] )

					If FieldPos( aEstrut[nJ] ) > 0

						FieldPut( FieldPos( aEstrut[nJ] ), aSX2[nI][nJ] )

					EndIf

				Next nJ

				SX2->X2_ARQUIVO := aSX2[nI][1] + cNome

				SX2->( MsUnLock() )

				IncProc( "Atualizando Dicionario de Arquivos..." )

			EndIf

		EndIf

	Next nI

Return cTexto

Static Function UPAtuSX3()
	Local aSX3 := {}
	Local aPHelpPor := {}
	Local aPHelpEng := {}
	Local aPHelpSpa := {}
	Local nI := 0
	Local nJ := 0
	Local lSX3 := .F.
	Local cTexto := ""
	Local cAlias := ""
	Local cOrdem := ""

	//Estrutura para gravacao dos itens no SX3
	Local aEstrut := {;
		"X3_ARQUIVO",;
		"X3_ORDEM",;
		"X3_CAMPO",;
		"X3_TIPO",;
		"X3_TAMANHO",;
		"X3_DECIMAL",;
		"X3_TITULO",;
		"X3_TITSPA",;
		"X3_TITENG",;
		"X3_DESCRIC",;
		"X3_DESCSPA",;
		"X3_DESCENG",;
		"X3_PICTURE",;
		"X3_VALID",;
		"X3_USADO",;
		"X3_RELACAO",;
		"X3_F3",;
		"X3_NIVEL",;
		"X3_RESERV",;
		"X3_CHECK",;
		"X3_TRIGGER",;
		"X3_PROPRI",;
		"X3_BROWSE",;
		"X3_VISUAL",;
		"X3_CONTEXT",;
		"X3_OBRIGAT",;
		"X3_VLDUSER",;
		"X3_CBOX",;
		"X3_CBOXSPA",;
		"X3_CBOXENG",;
		"X3_PICTVAR",;
		"X3_WHEN",;
		"X3_INIBRW",;
		"X3_GRPSXG",;
		"X3_FOLDER",;
		"X3_PYME",;
		"X3_CONDSQL",;
		"X3_IDXSRV",;
		"X3_ORTOGRA",;
		"X3_IDXFLD",;
		"X3_TELA",;
		"X3_AGRUP";
		}

	If cPaisLoc == "BRA"

		dbSelectArea( "SX3" )
		dbSetOrder( 2 )

		//Z00_FILIAL
		aPHelpPor := {""}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("Z00_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		AADD( aSX3, {;
			"Z00" /*X3_ARQUIVO*/,;
			cOrdem /*X3_ORDEM*/,;
			"Z00_FILIAL" /*X3_CAMPO*/,;
			"C" /*X3_TIPO*/,;
			1 /*X3_TAMANHO*/,;
			0 /*X3_DECIMAL*/,;
			"Filial      " /*X3_TITULO*/,;//máximo 12
		"Filial      " /*X3_TITSPA*/,;
			"Filial      " /*X3_TITENG*/,;
			"Filial da empresa        " /*X3_DESCRIC*/,; //maximo 25
		"Filial da empresa        " /*X3_DESCSPA*/,;
			"Filial da empresa        " /*X3_DESCENG*/,;
			""/*X3_PICTURE*/,;
			""/*X3_VALID*/,;
			_X3_USFILIAL /*X3_USADO*/,;
			"" /*X3_RELACAO*/,;
			"" /*X3_F3*/,;
			1 /*X3_NIVEL*/,;
			_X3_RESERV /*X3_RESERV*/,;
			"" /*X3_CHECK*/,;
			"" /*X3_TRIGGER*/,;
			"U" /*X3_PROPRI*/,;
			"N" /*X3_BROWSE*/,;
			"" /*X3_VISUAL*/,;
			"" /*X3_CONTEXT*/,;
			"" /*X3_OBRIGAT*/,; //_X3_OBRIGA
		"" /*X3_VLDUSER*/,;
			"" /*X3_CBOX*/,;
			"" /*X3_CBOXSPA*/,;
			"" /*X3_CBOXENG*/,;
			"" /*X3_PICTVAR*/,;
			"" /*X3_WHEN*/,;
			"" /*X3_INIBRW*/,;
			"033" /*X3_GRPSXG*/,;
			"" /*X3_FOLDER*/,;
			"" /*X3_PYME*/,;
			"" /*X3_CONDSQL*/,;
			"" /*X3_IDXSRV*/,;
			"" /*X3_ORTOGRA*/,;
			"" /*X3_IDXFLD*/,;
			"" /*X3_TELA*/,;
			"" /*X3_AGRUP*/;
			} )

		//Z00_CODIGO
		aPHelpPor := {""}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("Z00_CODIGO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		AADD( aSX3, {;
			"Z00" /*X3_ARQUIVO*/,;
			cOrdem /*X3_ORDEM*/,;
			"Z00_CODIGO" /*X3_CAMPO*/,;
			"C" /*X3_TIPO*/,;
			6 /*X3_TAMANHO*/,;
			0 /*X3_DECIMAL*/,;
			"Codigo Regra" /*X3_TITULO*/,;
			"Codigo Regra" /*X3_TITSPA*/,;
			"Codigo Regra" /*X3_TITENG*/,;
			"Codigo Cadastro Regra" /*X3_DESCRIC*/,;
			"Codigo Cadastro Regra" /*X3_DESCSPA*/,;
			"Codigo Cadastro Regra" /*X3_DESCENG*/,;
			"@!"/*X3_PICTURE*/,;
			""/*X3_VALID*/,;
			_X3_USADO /*X3_USADO*/,;
			"" /*X3_RELACAO*/,;
			"" /*X3_F3*/,;
			0 /*X3_NIVEL*/,;
			_X3_RESERV /*X3_RESERV*/,;
			"" /*X3_CHECK*/,;
			"" /*X3_TRIGGER*/,;
			"U" /*X3_PROPRI*/,;
			"S" /*X3_BROWSE*/,;
			"A" /*X3_VISUAL*/,;
			"R" /*X3_CONTEXT*/,;
			_X3_OBRIGA /*X3_OBRIGAT*/,; //_X3_OBRIGA
		"" /*X3_VLDUSER*/,;
			"" /*X3_CBOX*/,;
			"" /*X3_CBOXSPA*/,;
			"" /*X3_CBOXENG*/,;
			"" /*X3_PICTVAR*/,;
			"INCLUI" /*X3_WHEN*/,;
			"" /*X3_INIBRW*/,;
			"" /*X3_GRPSXG*/,;
			"" /*X3_FOLDER*/,;
			"" /*X3_PYME*/,;
			"" /*X3_CONDSQL*/,;
			"" /*X3_IDXSRV*/,;
			"N" /*X3_ORTOGRA*/,;
			"N" /*X3_IDXFLD*/,;
			"" /*X3_TELA*/,;
			"" /*X3_AGRUP*/;
			} )

		//Z00_FATOR
		aPHelpPor := {""}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("Z00_FATOR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		AADD( aSX3, {;
			"Z00" /*X3_ARQUIVO*/,;
			cOrdem /*X3_ORDEM*/,;
			"Z00_FATOR" /*X3_CAMPO*/,;
			"N" /*X3_TIPO*/,;
			1 /*X3_TAMANHO*/,;
			0 /*X3_DECIMAL*/,;
			"Vencimento  " /*X3_TITULO*/,;
			"Vencimento  " /*X3_TITSPA*/,;
			"Vencimento  " /*X3_TITENG*/,;
			"Fator Vencimento         " /*X3_DESCRIC*/,;
			"Fator Vencimento         " /*X3_DESCSPA*/,;
			"Fator Vencimento         " /*X3_DESCENG*/,;
			"9"/*X3_PICTURE*/,;
			""/*X3_VALID*/,;
			_X3_USADO /*X3_USADO*/,;
			"" /*X3_RELACAO*/,;
			"" /*X3_F3*/,;
			0 /*X3_NIVEL*/,;
			_X3_RESERV /*X3_RESERV*/,;
			"" /*X3_CHECK*/,;
			"" /*X3_TRIGGER*/,;
			"U" /*X3_PROPRI*/,;
			"S" /*X3_BROWSE*/,;
			"A" /*X3_VISUAL*/,;
			"R" /*X3_CONTEXT*/,;
			_X3_OBRIGA /*X3_OBRIGAT*/,; //_X3_OBRIGA
		"" /*X3_VLDUSER*/,;
			"" /*X3_CBOX*/,;
			"" /*X3_CBOXSPA*/,;
			"" /*X3_CBOXENG*/,;
			"" /*X3_PICTVAR*/,;
			"" /*X3_WHEN*/,;
			"" /*X3_INIBRW*/,;
			"" /*X3_GRPSXG*/,;
			"" /*X3_FOLDER*/,;
			"" /*X3_PYME*/,;
			"" /*X3_CONDSQL*/,;
			"" /*X3_IDXSRV*/,;
			"N" /*X3_ORTOGRA*/,;
			"N" /*X3_IDXFLD*/,;
			"" /*X3_TELA*/,;
			"" /*X3_AGRUP*/;
			} )

		//Z00_ASSUNT
		aPHelpPor := {""}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("Z00_ASSUNT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		AADD( aSX3, {;
			"Z00" /*X3_ARQUIVO*/,;
			cOrdem /*X3_ORDEM*/,;
			"Z00_ASSUNT" /*X3_CAMPO*/,;
			"C" /*X3_TIPO*/,;
			60 /*X3_TAMANHO*/,;
			0 /*X3_DECIMAL*/,;
			"Assunto  " /*X3_TITULO*/,;
			"Assunto  " /*X3_TITSPA*/,;
			"Assunto  " /*X3_TITENG*/,;
			"Assunto do Email" /*X3_DESCRIC*/,;
			"Assunto do Email" /*X3_DESCSPA*/,;
			"Assunto do Email" /*X3_DESCENG*/,;
			""/*X3_PICTURE*/,;
			""/*X3_VALID*/,;
			_X3_USADO /*X3_USADO*/,;
			"" /*X3_RELACAO*/,;
			"" /*X3_F3*/,;
			0 /*X3_NIVEL*/,;
			_X3_RESERV /*X3_RESERV*/,;
			"" /*X3_CHECK*/,;
			"" /*X3_TRIGGER*/,;
			"U" /*X3_PROPRI*/,;
			"S" /*X3_BROWSE*/,;
			"A" /*X3_VISUAL*/,;
			"R" /*X3_CONTEXT*/,;
			_X3_OBRIGA /*X3_OBRIGAT*/,; //_X3_OBRIGA
		"" /*X3_VLDUSER*/,;
			"" /*X3_CBOX*/,;
			"" /*X3_CBOXSPA*/,;
			"" /*X3_CBOXENG*/,;
			"" /*X3_PICTVAR*/,;
			"" /*X3_WHEN*/,;
			"" /*X3_INIBRW*/,;
			"" /*X3_GRPSXG*/,;
			"" /*X3_FOLDER*/,;
			"" /*X3_PYME*/,;
			"" /*X3_CONDSQL*/,;
			"" /*X3_IDXSRV*/,;
			"N" /*X3_ORTOGRA*/,;
			"N" /*X3_IDXFLD*/,;
			"" /*X3_TELA*/,;
			"" /*X3_AGRUP*/;
			} )

		//Z00_TEXTO
		aPHelpPor := {""}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("Z00_TEXTO ",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		AADD( aSX3, {;
			"Z00" /*X3_ARQUIVO*/,;
			cOrdem /*X3_ORDEM*/,;
			"Z00_TEXTO " /*X3_CAMPO*/,;
			"M" /*X3_TIPO*/,;
			10 /*X3_TAMANHO*/,;
			0 /*X3_DECIMAL*/,;
			"Texto Email" /*X3_TITULO*/,;
			"Texto Email" /*X3_TITSPA*/,;
			"Texto Email" /*X3_TITENG*/,;
			"Texto enviado no email   " /*X3_DESCRIC*/,;
			"Texto enviado no email   " /*X3_DESCSPA*/,;
			"Texto enviado no email   " /*X3_DESCENG*/,;
			""/*X3_PICTURE*/,;
			""/*X3_VALID*/,;
			_X3_USADO /*X3_USADO*/,;
			"" /*X3_RELACAO*/,;
			"" /*X3_F3*/,;
			0 /*X3_NIVEL*/,;
			_X3_RESERV /*X3_RESERV*/,;
			"" /*X3_CHECK*/,;
			"" /*X3_TRIGGER*/,;
			"U" /*X3_PROPRI*/,;
			"N" /*X3_BROWSE*/,;
			"A" /*X3_VISUAL*/,;
			"R" /*X3_CONTEXT*/,;
			"" /*X3_OBRIGAT*/,; //_X3_OBRIGA
		"" /*X3_VLDUSER*/,;
			"" /*X3_CBOX*/,;
			"" /*X3_CBOXSPA*/,;
			"" /*X3_CBOXENG*/,;
			"" /*X3_PICTVAR*/,;
			"" /*X3_WHEN*/,;
			"" /*X3_INIBRW*/,;
			"" /*X3_GRPSXG*/,;
			"" /*X3_FOLDER*/,;
			"" /*X3_PYME*/,;
			"" /*X3_CONDSQL*/,;
			"" /*X3_IDXSRV*/,;
			"N" /*X3_ORTOGRA*/,;
			"N" /*X3_IDXFLD*/,;
			"" /*X3_TELA*/,;
			"" /*X3_AGRUP*/;
			} )

		//Z00_COPIA1
		aPHelpPor := {""}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("Z00_COPIA1 ",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		AADD( aSX3, {;
			"Z00" /*X3_ARQUIVO*/,;
			cOrdem /*X3_ORDEM*/,;
			"Z00_COPIA1 " /*X3_CAMPO*/,;
			"C" /*X3_TIPO*/,;
			1 /*X3_TAMANHO*/,;
			0 /*X3_DECIMAL*/,;
			"Copia Vend. " /*X3_TITULO*/,;
			"Copia Vend. " /*X3_TITSPA*/,;
			"Copia Vend. " /*X3_TITENG*/,;
			"Copia para Vendedor         " /*X3_DESCRIC*/,;
			"Copia para Vendedor         " /*X3_DESCSPA*/,;
			"Copia para Vendedor         " /*X3_DESCENG*/,;
			"@!"/*X3_PICTURE*/,;
			""/*X3_VALID*/,;
			_X3_USADO /*X3_USADO*/,;
			"'0'" /*X3_RELACAO*/,;
			"" /*X3_F3*/,;
			0 /*X3_NIVEL*/,;
			_X3_RESERV /*X3_RESERV*/,;
			"" /*X3_CHECK*/,;
			"" /*X3_TRIGGER*/,;
			"U" /*X3_PROPRI*/,;
			"N" /*X3_BROWSE*/,;
			"A" /*X3_VISUAL*/,;
			"R" /*X3_CONTEXT*/,;
			_X3_OBRIGA /*X3_OBRIGAT*/,; //_X3_OBRIGA
		"" /*X3_VLDUSER*/,;
			"0=Nao;1=Sim" /*X3_CBOX*/,;
			"0=Nao;1=Sim" /*X3_CBOXSPA*/,;
			"0=Nao;1=Sim" /*X3_CBOXENG*/,;
			"" /*X3_PICTVAR*/,;
			"" /*X3_WHEN*/,;
			"" /*X3_INIBRW*/,;
			"" /*X3_GRPSXG*/,;
			"" /*X3_FOLDER*/,;
			"" /*X3_PYME*/,;
			"" /*X3_CONDSQL*/,;
			"" /*X3_IDXSRV*/,;
			"N" /*X3_ORTOGRA*/,;
			"N" /*X3_IDXFLD*/,;
			"" /*X3_TELA*/,;
			"" /*X3_AGRUP*/;
			} )

		//Z00_BOLETO
		aPHelpPor := {""}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("Z00_BOLETO ",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		AADD( aSX3, {;
			"Z00" /*X3_ARQUIVO*/,;
			cOrdem /*X3_ORDEM*/,;
			"Z00_BOLETO " /*X3_CAMPO*/,;
			"C" /*X3_TIPO*/,;
			1 /*X3_TAMANHO*/,;
			0 /*X3_DECIMAL*/,;
			"Envia Boleto" /*X3_TITULO*/,;
			"Envia Boleto" /*X3_TITSPA*/,;
			"Envia Boleto" /*X3_TITENG*/,;
			"Envia Boleto?            " /*X3_DESCRIC*/,;
			"Envia Boleto?            " /*X3_DESCSPA*/,;
			"Envia Boleto?            " /*X3_DESCENG*/,;
			"@!"/*X3_PICTURE*/,;
			""/*X3_VALID*/,;
			_X3_USADO /*X3_USADO*/,;
			"'0'" /*X3_RELACAO*/,;
			"" /*X3_F3*/,;
			0 /*X3_NIVEL*/,;
			_X3_RESERV /*X3_RESERV*/,;
			"" /*X3_CHECK*/,;
			"" /*X3_TRIGGER*/,;
			"U" /*X3_PROPRI*/,;
			"N" /*X3_BROWSE*/,;
			"A" /*X3_VISUAL*/,;
			"R" /*X3_CONTEXT*/,;
			_X3_OBRIGA /*X3_OBRIGAT*/,; //_X3_OBRIGA
		"" /*X3_VLDUSER*/,;
			"0=Nao;1=Sim" /*X3_CBOX*/,;
			"0=Nao;1=Sim" /*X3_CBOXSPA*/,;
			"0=Nao;1=Sim" /*X3_CBOXENG*/,;
			"" /*X3_PICTVAR*/,;
			"" /*X3_WHEN*/,;
			"" /*X3_INIBRW*/,;
			"" /*X3_GRPSXG*/,;
			"" /*X3_FOLDER*/,;
			"" /*X3_PYME*/,;
			"" /*X3_CONDSQL*/,;
			"" /*X3_IDXSRV*/,;
			"N" /*X3_ORTOGRA*/,;
			"N" /*X3_IDXFLD*/,;
			"" /*X3_TELA*/,;
			"" /*X3_AGRUP*/;
			} )

		//Z00_ATIVO
		aPHelpPor := {""}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("Z00_ATIVO ",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		AADD( aSX3, {;
			"Z00" /*X3_ARQUIVO*/,;
			cOrdem /*X3_ORDEM*/,;
			"Z00_ATIVO " /*X3_CAMPO*/,;
			"C" /*X3_TIPO*/,;
			1 /*X3_TAMANHO*/,;
			0 /*X3_DECIMAL*/,;
			"Envio Ativo " /*X3_TITULO*/,;
			"Envio Ativo " /*X3_TITSPA*/,;
			"Envio Ativo " /*X3_TITENG*/,;
			"Envio Ativo?" /*X3_DESCRIC*/,;
			"Envio Ativo?" /*X3_DESCSPA*/,;
			"Envio Ativo?" /*X3_DESCENG*/,;
			"@!"/*X3_PICTURE*/,;
			""/*X3_VALID*/,;
			_X3_USADO /*X3_USADO*/,;
			"'1'" /*X3_RELACAO*/,;
			"" /*X3_F3*/,;
			0 /*X3_NIVEL*/,;
			_X3_RESERV /*X3_RESERV*/,;
			"" /*X3_CHECK*/,;
			"" /*X3_TRIGGER*/,;
			"U" /*X3_PROPRI*/,;
			"N" /*X3_BROWSE*/,;
			"A" /*X3_VISUAL*/,;
			"R" /*X3_CONTEXT*/,;
			_X3_OBRIGA /*X3_OBRIGAT*/,; //_X3_OBRIGA
		"" /*X3_VLDUSER*/,;
			"0=Nao;1=Sim" /*X3_CBOX*/,;
			"0=Nao;1=Sim" /*X3_CBOXSPA*/,;
			"0=Nao;1=Sim" /*X3_CBOXENG*/,;
			"" /*X3_PICTVAR*/,;
			"" /*X3_WHEN*/,;
			"" /*X3_INIBRW*/,;
			"" /*X3_GRPSXG*/,;
			"" /*X3_FOLDER*/,;
			"" /*X3_PYME*/,;
			"" /*X3_CONDSQL*/,;
			"" /*X3_IDXSRV*/,;
			"N" /*X3_ORTOGRA*/,;
			"N" /*X3_IDXFLD*/,;
			"" /*X3_TELA*/,;
			"" /*X3_AGRUP*/;
			} )

		//Z01_FILIAL
		aPHelpPor := {""}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("Z01_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		AADD( aSX3, {;
			"Z01" /*X3_ARQUIVO*/,;
			cOrdem /*X3_ORDEM*/,;
			"Z01_FILIAL" /*X3_CAMPO*/,;
			"C" /*X3_TIPO*/,;
			1 /*X3_TAMANHO*/,;
			0 /*X3_DECIMAL*/,;
			"Filial      " /*X3_TITULO*/,;//máximo 12
		"Filial      " /*X3_TITSPA*/,;
			"Filial      " /*X3_TITENG*/,;
			"Filial da empresa        " /*X3_DESCRIC*/,; //maximo 25
		"Filial da empresa        " /*X3_DESCSPA*/,;
			"Filial da empresa        " /*X3_DESCENG*/,;
			""/*X3_PICTURE*/,;
			""/*X3_VALID*/,;
			_X3_USFILIAL /*X3_USADO*/,;
			"" /*X3_RELACAO*/,;
			"" /*X3_F3*/,;
			1 /*X3_NIVEL*/,;
			_X3_RESERV /*X3_RESERV*/,;
			"" /*X3_CHECK*/,;
			"" /*X3_TRIGGER*/,;
			"U" /*X3_PROPRI*/,;
			"N" /*X3_BROWSE*/,;
			"" /*X3_VISUAL*/,;
			"" /*X3_CONTEXT*/,;
			"" /*X3_OBRIGAT*/,; //_X3_OBRIGA
		"" /*X3_VLDUSER*/,;
			"" /*X3_CBOX*/,;
			"" /*X3_CBOXSPA*/,;
			"" /*X3_CBOXENG*/,;
			"" /*X3_PICTVAR*/,;
			"" /*X3_WHEN*/,;
			"" /*X3_INIBRW*/,;
			"033" /*X3_GRPSXG*/,;
			"" /*X3_FOLDER*/,;
			"" /*X3_PYME*/,;
			"" /*X3_CONDSQL*/,;
			"" /*X3_IDXSRV*/,;
			"" /*X3_ORTOGRA*/,;
			"" /*X3_IDXFLD*/,;
			"" /*X3_TELA*/,;
			"" /*X3_AGRUP*/;
			} )

		//Z01_CODIGO
		aPHelpPor := {""}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("Z01_CODIGO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		AADD( aSX3, {;
			"Z01" /*X3_ARQUIVO*/,;
			cOrdem /*X3_ORDEM*/,;
			"Z01_CODIGO" /*X3_CAMPO*/,;
			"C" /*X3_TIPO*/,;
			6 /*X3_TAMANHO*/,;
			0 /*X3_DECIMAL*/,;
			"Codigo Regra" /*X3_TITULO*/,;
			"Codigo Regra" /*X3_TITSPA*/,;
			"Codigo Regra" /*X3_TITENG*/,;
			"Codigo Cadastro Regra" /*X3_DESCRIC*/,;
			"Codigo Cadastro Regra" /*X3_DESCSPA*/,;
			"Codigo Cadastro Regra" /*X3_DESCENG*/,;
			"@!"/*X3_PICTURE*/,;
			""/*X3_VALID*/,;
			"" /*X3_USADO*/,;
			"" /*X3_RELACAO*/,;
			"" /*X3_F3*/,;
			0 /*X3_NIVEL*/,;
			_X3_RESERV /*X3_RESERV*/,;
			"" /*X3_CHECK*/,;
			"" /*X3_TRIGGER*/,;
			"U" /*X3_PROPRI*/,;
			"N" /*X3_BROWSE*/,;
			"V" /*X3_VISUAL*/,;
			"R" /*X3_CONTEXT*/,;
			"" /*X3_OBRIGAT*/,; //_X3_OBRIGA
		"" /*X3_VLDUSER*/,;
			"" /*X3_CBOX*/,;
			"" /*X3_CBOXSPA*/,;
			"" /*X3_CBOXENG*/,;
			"" /*X3_PICTVAR*/,;
			"" /*X3_WHEN*/,;
			"" /*X3_INIBRW*/,;
			"" /*X3_GRPSXG*/,;
			"" /*X3_FOLDER*/,;
			"" /*X3_PYME*/,;
			"" /*X3_CONDSQL*/,;
			"" /*X3_IDXSRV*/,;
			"N" /*X3_ORTOGRA*/,;
			"N" /*X3_IDXFLD*/,;
			"" /*X3_TELA*/,;
			"" /*X3_AGRUP*/;
			} )

		//Z01_CLIENT
		aPHelpPor := {""}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("Z01_CLIENT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		AADD( aSX3, {;
			"Z01" /*X3_ARQUIVO*/,;
			cOrdem /*X3_ORDEM*/,;
			"Z01_CLIENT" /*X3_CAMPO*/,;
			"C" /*X3_TIPO*/,;
			6 /*X3_TAMANHO*/,;
			0 /*X3_DECIMAL*/,;
			"Cliente" /*X3_TITULO*/,;
			"Cliente" /*X3_TITSPA*/,;
			"Cliente" /*X3_TITENG*/,;
			"Codigo Cliente" /*X3_DESCRIC*/,;
			"Codigo Cliente" /*X3_DESCSPA*/,;
			"Codigo Cliente" /*X3_DESCENG*/,;
			"@!" /*X3_PICTURE*/,;
			"" /*X3_VALID*/,;
			_X3_USADO /*X3_USADO*/,; //_X3_USADO
		"" /*X3_RELACAO*/,;
			"SA1" /*X3_F3*/,;
			0 /*X3_NIVEL*/,;
			_X3_RESERV /*X3_RESERV*/,;
			"" /*X3_CHECK*/,;
			"" /*X3_TRIGGER*/,;
			"U" /*X3_PROPRI*/,;
			"N" /*X3_BROWSE*/,;
			"A" /*X3_VISUAL*/,;
			"R" /*X3_CONTEXT*/,;
			_X3_OBRIGA /*X3_OBRIGAT*/,; //_X3_OBRIGA
		"" /*X3_VLDUSER*/,;
			"" /*X3_CBOX*/,;
			"" /*X3_CBOXSPA*/,;
			"" /*X3_CBOXENG*/,;
			"" /*X3_PICTVAR*/,;
			"" /*X3_WHEN*/,;
			"" /*X3_INIBRW*/,;
			"" /*X3_GRPSXG*/,;
			"" /*X3_FOLDER*/,;
			"" /*X3_PYME*/,;
			"" /*X3_CONDSQL*/,;
			"" /*X3_IDXSRV*/,;
			"N" /*X3_ORTOGRA*/,;
			"N" /*X3_IDXFLD*/,;
			"" /*X3_TELA*/,;
			"" /*X3_AGRUP*/;
			} )

		//Z01_LOJA
		aPHelpPor := {""}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("Z01_LOJA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		AADD( aSX3, {;
			"Z01" /*X3_ARQUIVO*/,;
			cOrdem /*X3_ORDEM*/,;
			"Z01_LOJA" /*X3_CAMPO*/,;
			"C" /*X3_TIPO*/,;
			TAMSX3( "A1_LOJA" )[1] /*X3_TAMANHO*/,;
			0 /*X3_DECIMAL*/,;
			"Loja" /*X3_TITULO*/,;
			"Loja" /*X3_TITSPA*/,;
			"Loja" /*X3_TITENG*/,;
			"Loja Cliente" /*X3_DESCRIC*/,;
			"Loja Cliente" /*X3_DESCSPA*/,;
			"Loja Cliente" /*X3_DESCENG*/,;
			"@!" /*X3_PICTURE*/,;
			"" /*X3_VALID*/,;
			_X3_USADO /*X3_USADO*/,; //_X3_USADO
		"" /*X3_RELACAO*/,;
			"" /*X3_F3*/,;
			0 /*X3_NIVEL*/,;
			_X3_RESERV /*X3_RESERV*/,;
			"" /*X3_CHECK*/,;
			"" /*X3_TRIGGER*/,;
			"U" /*X3_PROPRI*/,;
			"N" /*X3_BROWSE*/,;
			"A" /*X3_VISUAL*/,;
			"R" /*X3_CONTEXT*/,;
			_X3_OBRIGA /*X3_OBRIGAT*/,; //_X3_OBRIGA
		"" /*X3_VLDUSER*/,;
			"" /*X3_CBOX*/,;
			"" /*X3_CBOXSPA*/,;
			"" /*X3_CBOXENG*/,;
			"" /*X3_PICTVAR*/,;
			"" /*X3_WHEN*/,;
			"" /*X3_INIBRW*/,;
			"" /*X3_GRPSXG*/,;
			"" /*X3_FOLDER*/,;
			"" /*X3_PYME*/,;
			"" /*X3_CONDSQL*/,;
			"" /*X3_IDXSRV*/,;
			"N" /*X3_ORTOGRA*/,;
			"N" /*X3_IDXFLD*/,;
			"" /*X3_TELA*/,;
			"" /*X3_AGRUP*/;
			} )

		//Z01_NOME
		aPHelpPor := {""}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("Z01_NOME",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		AADD( aSX3, {;
			"Z01" /*X3_ARQUIVO*/,;
			cOrdem /*X3_ORDEM*/,;
			"Z01_NOME" /*X3_CAMPO*/,;
			"C" /*X3_TIPO*/,;
			30 /*X3_TAMANHO*/,;
			0 /*X3_DECIMAL*/,;
			"Nome" /*X3_TITULO*/,;
			"Nome" /*X3_TITSPA*/,;
			"Nome" /*X3_TITENG*/,;
			"Nome Cliente" /*X3_DESCRIC*/,;
			"Nome Cliente" /*X3_DESCSPA*/,;
			"Nome Cliente" /*X3_DESCENG*/,;
			"@!" /*X3_PICTURE*/,;
			"" /*X3_VALID*/,;
			_X3_USADO /*X3_USADO*/,; //_X3_USADO
		"" /*X3_RELACAO*/,;
			"" /*X3_F3*/,;
			0 /*X3_NIVEL*/,;
			_X3_RESERV /*X3_RESERV*/,;
			"" /*X3_CHECK*/,;
			"" /*X3_TRIGGER*/,;
			"U" /*X3_PROPRI*/,;
			"N" /*X3_BROWSE*/,;
			"V" /*X3_VISUAL*/,;
			"V" /*X3_CONTEXT*/,;
			"" /*X3_OBRIGAT*/,; //_X3_OBRIGA
		"" /*X3_VLDUSER*/,;
			"" /*X3_CBOX*/,;
			"" /*X3_CBOXSPA*/,;
			"" /*X3_CBOXENG*/,;
			"" /*X3_PICTVAR*/,;
			"" /*X3_WHEN*/,;
			"" /*X3_INIBRW*/,;
			"" /*X3_GRPSXG*/,;
			"" /*X3_FOLDER*/,;
			"" /*X3_PYME*/,;
			"" /*X3_CONDSQL*/,;
			"" /*X3_IDXSRV*/,;
			"N" /*X3_ORTOGRA*/,;
			"N" /*X3_IDXFLD*/,;
			"" /*X3_TELA*/,;
			"" /*X3_AGRUP*/;
			} )

		//Z01_PESSOA
		aPHelpPor := {""}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("Z01_PESSOA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		AADD( aSX3, {;
			"Z01" /*X3_ARQUIVO*/,;
			cOrdem /*X3_ORDEM*/,;
			"Z01_PESSOA" /*X3_CAMPO*/,;
			"C" /*X3_TIPO*/,;
			1 /*X3_TAMANHO*/,;
			0 /*X3_DECIMAL*/,;
			"Pessoa" /*X3_TITULO*/,;
			"Pessoa" /*X3_TITSPA*/,;
			"Pessoa" /*X3_TITENG*/,;
			"Tipo Pessoa" /*X3_DESCRIC*/,;
			"Tipo Pessoa" /*X3_DESCSPA*/,;
			"Tipo Pessoa" /*X3_DESCENG*/,;
			"@!" /*X3_PICTURE*/,;
			"" /*X3_VALID*/,;
			_X3_USADO /*X3_USADO*/,; //_X3_USADO
		"" /*X3_RELACAO*/,;
			"" /*X3_F3*/,;
			0 /*X3_NIVEL*/,;
			_X3_RESERV /*X3_RESERV*/,;
			"" /*X3_CHECK*/,;
			"" /*X3_TRIGGER*/,;
			"U" /*X3_PROPRI*/,;
			"N" /*X3_BROWSE*/,;
			"V" /*X3_VISUAL*/,;
			"V" /*X3_CONTEXT*/,;
			"" /*X3_OBRIGAT*/,; //_X3_OBRIGA
		"" /*X3_VLDUSER*/,;
			"F=Fisica;J=Juridica" /*X3_CBOX*/,;
			"F=Fisica;J=Juridica" /*X3_CBOXSPA*/,;
			"F=Fisica;J=Juridica" /*X3_CBOXENG*/,;
			"" /*X3_PICTVAR*/,;
			"" /*X3_WHEN*/,;
			"" /*X3_INIBRW*/,;
			"" /*X3_GRPSXG*/,;
			"" /*X3_FOLDER*/,;
			"" /*X3_PYME*/,;
			"" /*X3_CONDSQL*/,;
			"" /*X3_IDXSRV*/,;
			"N" /*X3_ORTOGRA*/,;
			"N" /*X3_IDXFLD*/,;
			"" /*X3_TELA*/,;
			"" /*X3_AGRUP*/;
			} )

		//Z01_CGC
		aPHelpPor := {""}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("Z01_CGC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		AADD( aSX3, {;
			"Z01" /*X3_ARQUIVO*/,;
			cOrdem /*X3_ORDEM*/,;
			"Z01_CGC" /*X3_CAMPO*/,;
			"C" /*X3_TIPO*/,;
			14 /*X3_TAMANHO*/,;
			0 /*X3_DECIMAL*/,;
			"CGC" /*X3_TITULO*/,;
			"CGC" /*X3_TITSPA*/,;
			"CGC" /*X3_TITENG*/,;
			"CPF/CNPJ" /*X3_DESCRIC*/,;
			"CPF/CNPJ" /*X3_DESCSPA*/,;
			"CPF/CNPJ" /*X3_DESCENG*/,;
			"@!" /*X3_PICTURE*/,;
			"" /*X3_VALID*/,;
			_X3_USADO /*X3_USADO*/,; //_X3_USADO
		"" /*X3_RELACAO*/,;
			"" /*X3_F3*/,;
			0 /*X3_NIVEL*/,;
			_X3_RESERV /*X3_RESERV*/,;
			"" /*X3_CHECK*/,;
			"" /*X3_TRIGGER*/,;
			"U" /*X3_PROPRI*/,;
			"N" /*X3_BROWSE*/,;
			"V" /*X3_VISUAL*/,;
			"V" /*X3_CONTEXT*/,;
			"" /*X3_OBRIGAT*/,; //_X3_OBRIGA
		"" /*X3_VLDUSER*/,;
			"" /*X3_CBOX*/,;
			"" /*X3_CBOXSPA*/,;
			"" /*X3_CBOXENG*/,;
			"" /*X3_PICTVAR*/,;
			"" /*X3_WHEN*/,;
			"" /*X3_INIBRW*/,;
			"" /*X3_GRPSXG*/,;
			"" /*X3_FOLDER*/,;
			"" /*X3_PYME*/,;
			"" /*X3_CONDSQL*/,;
			"" /*X3_IDXSRV*/,;
			"N" /*X3_ORTOGRA*/,;
			"N" /*X3_IDXFLD*/,;
			"" /*X3_TELA*/,;
			"" /*X3_AGRUP*/;
			} )

		//Z01_CIDADE
		aPHelpPor := {""}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("Z01_CIDADE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		AADD( aSX3, {;
			"Z01" /*X3_ARQUIVO*/,;
			cOrdem /*X3_ORDEM*/,;
			"Z01_CIDADE" /*X3_CAMPO*/,;
			"C" /*X3_TIPO*/,;
			30 /*X3_TAMANHO*/,;
			0 /*X3_DECIMAL*/,;
			"Cidade" /*X3_TITULO*/,;
			"Cidade" /*X3_TITSPA*/,;
			"Cidade" /*X3_TITENG*/,;
			"Cidade Cliente" /*X3_DESCRIC*/,;
			"Cidade Cliente" /*X3_DESCSPA*/,;
			"Cidade Cliente" /*X3_DESCENG*/,;
			"@!" /*X3_PICTURE*/,;
			"" /*X3_VALID*/,;
			_X3_USADO /*X3_USADO*/,; //_X3_USADO
		"" /*X3_RELACAO*/,;
			"" /*X3_F3*/,;
			0 /*X3_NIVEL*/,;
			_X3_RESERV /*X3_RESERV*/,;
			"" /*X3_CHECK*/,;
			"" /*X3_TRIGGER*/,;
			"U" /*X3_PROPRI*/,;
			"N" /*X3_BROWSE*/,;
			"V" /*X3_VISUAL*/,;
			"V" /*X3_CONTEXT*/,;
			"" /*X3_OBRIGAT*/,; //_X3_OBRIGA
		"" /*X3_VLDUSER*/,;
			"" /*X3_CBOX*/,;
			"" /*X3_CBOXSPA*/,;
			"" /*X3_CBOXENG*/,;
			"" /*X3_PICTVAR*/,;
			"" /*X3_WHEN*/,;
			"" /*X3_INIBRW*/,;
			"" /*X3_GRPSXG*/,;
			"" /*X3_FOLDER*/,;
			"" /*X3_PYME*/,;
			"" /*X3_CONDSQL*/,;
			"" /*X3_IDXSRV*/,;
			"N" /*X3_ORTOGRA*/,;
			"N" /*X3_IDXFLD*/,;
			"" /*X3_TELA*/,;
			"" /*X3_AGRUP*/;
			} )

		//Z01_UF
		aPHelpPor := {""}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("Z01_UF",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		AADD( aSX3, {;
			"Z01" /*X3_ARQUIVO*/,;
			cOrdem /*X3_ORDEM*/,;
			"Z01_UF" /*X3_CAMPO*/,;
			"C" /*X3_TIPO*/,;
			2 /*X3_TAMANHO*/,;
			0 /*X3_DECIMAL*/,;
			"UF" /*X3_TITULO*/,;
			"UF" /*X3_TITSPA*/,;
			"UF" /*X3_TITENG*/,;
			"Estado Cliente" /*X3_DESCRIC*/,;
			"Estado Cliente" /*X3_DESCSPA*/,;
			"Estado Cliente" /*X3_DESCENG*/,;
			"@!" /*X3_PICTURE*/,;
			"" /*X3_VALID*/,;
			_X3_USADO /*X3_USADO*/,; //_X3_USADO
		"" /*X3_RELACAO*/,;
			"" /*X3_F3*/,;
			0 /*X3_NIVEL*/,;
			_X3_RESERV /*X3_RESERV*/,;
			"" /*X3_CHECK*/,;
			"" /*X3_TRIGGER*/,;
			"U" /*X3_PROPRI*/,;
			"N" /*X3_BROWSE*/,;
			"V" /*X3_VISUAL*/,;
			"V" /*X3_CONTEXT*/,;
			"" /*X3_OBRIGAT*/,; //_X3_OBRIGA
		"" /*X3_VLDUSER*/,;
			"" /*X3_CBOX*/,;
			"" /*X3_CBOXSPA*/,;
			"" /*X3_CBOXENG*/,;
			"" /*X3_PICTVAR*/,;
			"" /*X3_WHEN*/,;
			"" /*X3_INIBRW*/,;
			"" /*X3_GRPSXG*/,;
			"" /*X3_FOLDER*/,;
			"" /*X3_PYME*/,;
			"" /*X3_CONDSQL*/,;
			"" /*X3_IDXSRV*/,;
			"N" /*X3_ORTOGRA*/,;
			"N" /*X3_IDXFLD*/,;
			"" /*X3_TELA*/,;
			"" /*X3_AGRUP*/;
			} )

	EndIf

	dbSelectArea( "SX3" )
	SX3->( dbSetOrder( 2 ) )

	For nI := 1 To Len( aSX3 )

		If !Empty( aSX3[nI][1] )

			If !SX3->( MsSeek( aSX3[nI][3] ) )

				cOrdem := ProxOrdem( aSX3[nI][1] )
				aSX3[nI][2] := cOrdem

				lSX3 := .T.

				If !( aSX3[nI][1] $ cAlias )

					cAlias += aSX3[nI][1] + "/"

					AADD( aArqUpd, aSX3[nI][1] )

				EndIf

				RecLock( "SX3", .T. )

				For nJ := 1 To Len( aSX3[nI] )

					If FieldPos( aEstrut[nJ] ) > 0

						FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )

					EndIf

				Next nJ

				SX3->( MsUnLock() )

			EndIf

		EndIf

	Next nI

	If lSX3

		cTexto := "Foram alteradas as estruturas das seguintes tabelas : " + cAlias + CRLF

	EndIf

Return cTexto

Static Function UPAtuSIX()
	Local cTexto  := ""
	Local lSix    := .F.
	Local aSix    := {}
	Local aEstrut := {}
	Local aOld    := {}
	Local nOld    := 0
	Local nI      := 0
	Local nJ      := 0
	Local cAlias  := ""
	Local lDelInd := .F.
	Local cDelInd := ""

	aEstrut := {;
		"INDICE",;
		"ORDEM",;
		"CHAVE",;
		"DESCRICAO",;
		"DESCSPA",;
		"DESCENG",;
		"PROPRI",;
		"F3",;
		"NICKNAME",;
		"SHOWPESQ";
		}

	AADD( aSIX, {;
		"Z00" /*INDICE*/,;
		"1" /*ORDEM*/,;
		"Z00_FILIAL + Z00_CODIGO" /*CHAVE*/,;
		"Codigo" /*DESCRICAO*/,;
		"Codigo" /*DESCSPA*/,;
		"Codigo" /*DESCENG*/,;
		"U" /*PROPRI*/,;
		"" /*F3*/,;
		"" /*NICKNAME*/,;
		"S" /*SHOWPESQ*/;
		} )

	AADD( aSIX, {;
		"Z01" /*INDICE*/,;
		"1" /*ORDEM*/,;
		"Z01_FILIAL+Z01_CODIGO+Z01_CLIENT+Z01_LOJA" /*CHAVE*/,;
		"Codigo Regra+Cliente+Loja" /*DESCRICAO*/,;
		"Codigo Regra+Cliente+Loja" /*DESCSPA*/,;
		"Codigo Regra+Cliente+Loja" /*DESCENG*/,;
		"U" /*PROPRI*/,;
		"" /*F3*/,;
		"" /*NICKNAME*/,;
		"S" /*SHOWPESQ*/;
		} )


	ProcRegua( Len( aSIX ) )

	dbSelectArea( "SIX" )
	SIX->( dbSetOrder( 1 ) )

	For nI := 1 To Len( aSIX )

		If !Empty( aSIX[nI][1] )

			If !SIX->( MsSeek( aSIX[nI][1] + aSIX[nI][2] ) )

				If SIX->PROPRI <> "S"

					aOld := {}

					While !SIX->( EOF() )  .AND. SIX->INDICE == aSIX[nI][1]

						AADD( aOld, SIX->( RecNo() ) )

						dbSelectArea( "SIX" )

						SIX->( dbSkip() )

					End

					For nOld := 1 To Len( aOld )

						SIX->( MsGoTo( aOld[nOld] ) )

						RecLock( "SIX" )

						SIX->ORDEM := Soma1( SIX->ORDEM, Len( SIX->ORDEM ) )

						SIX->( MsUnLock() )

					Next nOld

				EndIf

				lDelInd := .T. //Se for alteracao precisa apagar o indice do banco

			Else

				lDelInd := .F.

			EndIf

			If !SIX->( MsSeek( aSIX[nI][1] + aSIX[nI][2] ) )

				RecLock( "SIX", .T. )

			Else

				RecLock( "SIX", .F. )

			EndIf

			If UPPER( AllTrim( CHAVE ) ) <> UPPER( AllTrim( aSIX[nI][3] ) )

				AADD( aArqUpd, aSIX[nI][1] )

				lSIX := .T.

				If !( aSIX[nI][1] $ cAlias )

					cAlias += aSIX[nI][1] + "/"

				EndIf

				For nJ := 1 To Len( aSIX[nI] )

					If FieldPos( aEstrut[nJ] ) > 0

						FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )

					EndIf

				Next nJ

				SIX->( MsUnLock() )

				cTexto += ( aSix[nI][1] + " - " + aSix[nI][3] + CRLF )

				If lDelInd

					TcInternal( 60, RetSqlName( aSix[nI][1] ) + "|" + RetSqlName( aSix[nI][1] ) + aSix[nI][2] ) //Exclui sem precisar baixar o TOP

				Endif

			EndIf

		EndIf

	Next nI

	If lSIX

		cTexto += "Indíces atualizados  : " + cAlias + CRLF

	EndIf

	If !Empty( cDelInd )

		cTexto += "Apague os indíces das tabelas: " + cDelInd + CRLF

	EndIf

Return cTexto


Static Function MyOpenSM0()

	Local nLoop := 0
	For nLoop := 1 To 20
		dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. )
		If !Empty( Select( "SM0" ) )
			lOpen := .T.
			dbSetIndex("SIGAMAT.IND")
			Exit
		EndIf
		Sleep( 500 )

	Next nLoop

	If !lOpen
		Aviso( "Atenção!", "Não foi possivel a abertura da tabela de empresas de forma exclusiva!", { "Ok" }, 2 )
	EndIf

Return lOpen

Static Function ProxOrdem( cTabela, cOrdem )

	Local aOrdem 	:= { "0", "1", "2", "3", "4", "5", "6", "7", "8", "9", "A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N", "O", "P", "Q", "R", "S", "T", "U", "V", "X", "W", "Y", "Z" }
	Local cProxOrdem := ""
	Local nX := 0
	Local aAreaSX3 := SX3->( GetArea() )

	Default cOrdem := ""

	If Empty( cOrdem )

		dbSelectArea( "SX3" )
		SX3->( dbSetOrder( 1 ) )

		If SX3->( MsSeek( cTabela ) )

			While SX3->X3_ARQUIVO == cTabela .AND. !SX3->( EOF() )

				cOrdem := SX3->X3_ORDEM

				SX3->( dbSkip() )

			End

		Else

			cOrdem := "00"

		EndIf

	Endif

	If Val( SubStr( cOrdem, 2, 1 ) ) < 9

		cProxOrdem := SubStr( cOrdem, 1, 1 ) + Str( ( Val( SubStr( cOrdem, 2, 1 ) ) + 1 ), 1 )

	Else

		For nX := 1 To Len( aOrdem )

			If aOrdem[nX] == SubStr( cOrdem, 1, 1 )

				Exit

			Endif

		Next

		cProxOrdem := aOrdem[nX+1] + "0"

	Endif

	SX3->( RestArea( aAreaSX3 ) )

Return cProxOrdem


Static Function Feriado()
	Local lFeriado := .F.
	Local cHoje := DtoC(Date())
	Local cData := ''

	DbSelectArea("SX5")
	DbSetOrder(1)
	DbSeek(xFilial("SX5") + "63")
	Do While !SX5->(EoF()) .And. !lFeriado
		cData = SubStr(SX5->X5_DESCRI, 1, At(" ", SX5->X5_DESCRI)-1)
		//Tenta data completa
		If cHoje == cData .Or. SubStr(cHoje, 1, 5) == cData
			lFeriado := .T.
			Exit
		EndIf
		If (SX5->X5_TABELA != "63")
			Exit
		EndIf
		SX5->(DbSkip())
	EndDo
	SX5->(DbCloseArea())
Return lFeriado

User Function FBTRSA02(aParam)
	Local nDia    := Dow(date())
	Local cDia	  := ""
	Local cData   := ""
	Local cQuery  := ""
	Local cCli	  := ""
	Local cLoj 	  := ""
	Local cDescri := "Gera Email de Orcamento com Cobrança."
	Local _lSch		:= isblind()
	Local aDias 	:= {"", " Segunda-Feira", " Terça-Feira", " Quarta-Feira", " Quinta-Feira", " Sexta-Feira"}
	Local aDiasAux := {}
	Local lAchou := .F.
	Local nI := 1
	Local _cLogTeste := ""
	local lVldCobMail := .T.
	Local lExeHora := .F. 	//Variável criada para corrigir o BUG da medlive de execução na hora incorreta.
	// Para isso é criada um agendamento com o numero de execuções desejadas +1
	// No caso duas execuções.
	// Verifica-se se o horário é as 00H, caso seja, não executa a rotina

	//Conout("Diognes - iniciou  rotina" + DtoC(Date()) + " - " + Time())
	//conout("FBTRSA02 - Inicio Rotina Envio de Cobranças.")
	//Bloco adicionado devido ao Bug do serviço de schedule. O mesmo está disparando os schedules às 00:00
	//Independente do primeiro horário agendado.
	//Adicionado dia 08/08/2019
	nHora := Val(Substr(Time(),1,2))
	If nHora >= 22 .Or. (nHora >= 0 .And. nHora <= 8) //13:40:00
		lExeHora := .F.
	Else
		If _lSch
			RpcSetType(3)
			RpcSetEnv(aParam[1],aParam[2],,,"FAT")
		Else
			RpcClearEnv()
			RpcSetType(3)
			RPCSetEnv("01", "0101",,,"FAT")
		EndIf
		// Verifica se é feriado
		lExeHora := !Feriado()
		////conout("Executando o processo na hora: " +Time())
	EndIf
	If lExeHora
		cDia := aDias[nDia]

		Z00->(dbSetOrder(1))
		Z00->(dbGoTop())
		SA1->(dbSetOrder(1))
		SE1->(dbSetOrder(1))
		Z00->(dbSetOrder(1))

		While !Z00->(Eof())
			_cLogTeste += "Inicio da Regra: " + Z00->Z00_CODIGO + DtoC(Date()) + " - " + Time()  + "  !" + Chr(13)+Chr(10)

			lAchou := .F.
			aDiasAux := {}
			aDiasAux := StrToKarr(Z00->Z00_DIASEM, ' ')

			For nI := 1 To Len(aDiasAux)
				If  AllTrim(aDiasAux[nI]) == AllTrim(cDia)
					lAchou := .T.
				EndIf
			Next

			If Z00->Z00_ATIVO == '1' .And. lAchou
				_cLogTeste += "FBTRSA02 - Inicio Rotina Envio de Cobranças. " + DtoC(Date()) + " - " + Time()  + "  !" + Chr(13)+Chr(10)

				_cLogTeste += "Regra Ativa!! Fator: " + cValToChar(Z00->Z00_FATOR)  + Chr(13)+Chr(10)

				cData := DtoS(Date() + Z00->Z00_FATOR)

				cQuery := ""
				cQuery += "SELECT E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_NATUREZ,E1_PORTADO,E1_CLIENTE,E1_LOJA,E1_EMISSAO,E1_VENCTO,E1_VENCREA,E1_VALOR,A1_MENVCO,A1_MMAILCO,A1_VEND,A1_CGC,A1_NREDUZ,E1_SALDO,E1_EMPENH FROM " + RetSqlName("SE1") + " SE1 "
				cQuery += "INNER JOIN " + RetSqlName("SA1") + " SA1 "
				cQuery += "ON A1_COD = E1_CLIENTE AND A1_LOJA = E1_LOJA AND SA1.D_E_L_E_T_ <> '*' "
				cQuery += "LEFT JOIN ( SELECT DISTINCT F2_FILIAL, F2_DOC, F2_SERIE, F2_CLIENTE, F2_LOJA, F2_COND FROM SF2010 WITH(NOLOCK) WHERE SF2010.D_E_L_E_T_ <> '*') SF2 ON F2_FILIAL = E1_FILIAL AND F2_DOC = E1_NUM AND F2_SERIE = E1_SERIE AND F2_CLIENTE = E1_CLIENTE AND F2_LOJA = E1_LOJA "
				cQuery += "WHERE SE1.D_E_L_E_T_  <> '*' "
				cQuery += "AND SE1.E1_FILIAL = '" + xFilial("SE1") + "' "
				cQuery += "AND SE1.E1_VENCTO = '" + cData + "' "
				cQuery += "AND SE1.E1_BAIXA = '' "
				cQuery += "AND SE1.E1_TIPO IN ('NF', 'FT') "
				cQuery += "AND SA1.A1_MENVCO = 'S' "
				cQuery += "AND COALESCE(F2_COND, '') NOT IN ('046','047','077','151','052','071','005') "
				cQuery += "AND SA1.A1_COD+SA1.A1_LOJA NOT IN ( "
				cQuery += "SELECT Z01_CLIENT+Z01_LOJA FROM " + RetSqlName("Z01") + " Z01 "
				cQuery += "WHERE Z01.D_E_L_E_T_ <> '*' "
				cQuery += "  AND Z01_CODIGO  = '" + Z00->Z00_CODIGO + "' "
				cQuery += " )"

				If (AllTrim(Z00->Z00_SEGMEN) == "Público")
					cQuery += " AND SA1.A1_SATIV1 = '000001' "
				ElseIf (AllTrim(Z00->Z00_SEGMEN) == "Privado")
					cQuery += " AND SA1.A1_SATIV1 <> '000001' "
				End

				cQuery += " ORDER BY E1_FILIAL,E1_CLIENTE,E1_LOJA,E1_VENCTO "

				_cLogTeste += "Query: " + Chr(13)+Chr(10)
				_cLogTeste += cQuery + Chr(13)+Chr(10)
				_cLogTeste += Chr(13)+Chr(10)

				MemoWrite("SQLFBTRS002_R"+Z00->Z00_CODIGO+".txt", _cLogTeste)
				MemoWrite("C:\TEMP\SQLFBTRS002_R"+Z00->Z00_CODIGO+".txt",cQuery)

				TCQUERY cQuery NEW ALIAS "LFTRB"

				Count to nReg

				dbselectarea("LFTRB")
				dbGotop()
				//ProcRegua(nReg)
////				While !Eof()
////
////                 //				While !(LFTRB->(Eof())) 
////					_cLogTeste += "Email deverá ser enviado para o cliente" + Chr(13)+Chr(10)
////					_cLogTeste += LFTRB->E1_CLIENTE + ' - ' + LFTRB->A1_NREDUZ  + Chr(13)+Chr(10)
////					_cLogTeste += Chr(13)+Chr(10)
////
////					cFil     := LFTRB->E1_FILIAL
////					cCli     := LFTRB->E1_CLIENTE
////					cNomCli  := LFTRB->A1_NREDUZ
////					cCnpj    := LFTRB->A1_CGC
////					cLoj     := LFTRB->E1_LOJA
////					oProcess := TWFProcess():New( "FBTRS002", cDescri )
////
////					oProcess:NewTask( "Integracao", "\workflow\fontes\fbtrs002.htm" )
////
////					oProcess:cSubject := EnCodeUtf8(AllTrim(Z00->Z00_ASSUNTO))
////
////
////
////					cTexto := ""
////					SYP->(dbSetOrder(1))
////					If SYP->(MsSeek(xFilial('SYP')+Z00->Z00_TEXTO))
////						cChave := SYP->YP_CHAVE
////						While !SYP->(Eof()) .AND. SYP->YP_CHAVE == cChave
////							cTexto += AllTrim(STRTran(SYP->YP_TEXTO,'\13\10','<br>'))
////							SYP->(dbSkip())
////						End
////
////					EndIf
////
////					_cLogTeste += "Cabeçalho: " +  cTexto + Chr(13)+Chr(10)
////					_cLogTeste += Chr(13)+Chr(10)
////
////					oHtml := oProcess:oHTML
////
////					//cabeçalho e-mail
////					oHTML:ValByName( "ctex", cTexto )
////					oHTML:ValByName( "clie", AllTrim(cNomCli) + ' - ' + IIf(Len(AllTrim(LFTRB->A1_CGC))<>14,Transform(cCnpj,"@R 999.999.999-99"),Transform(cCnpj,"@R 99.999.999/9999-99")) )
////					oHTML:ValByName( "cMail", 'financeiromedlive@medlive.com.br')//financeiromedlive@medlive.com.br
////					//oHTML:ValByName( "loja", cLoj )
////
////				    // Assis em 07/03/23
////					oProcess:cTo   :=  LFTRB->A1_MMAILCO //Coloque aqui o destinatario do Email.
////					if lVldCobMail
////						oProcess:cTo   :=  'assis@leef.com.br;feidt@medlive.com.br' // LFTRB->A1_MMAILCO //Coloque aqui o destinatario do Email.
////						oProcess:cBCC   :=  'ftheisen@medlive.com.br'               // cópia oculta
////					endif
////					oProcess:cTo   :=  'assis@leef.com.br;feidt@medlive.com.br' // LFTRB->A1_MMAILCO //Coloque aqui o destinatario do Email.
////
////					_cLogTeste += "Email que receberá: " +  LFTRB->A1_MMAILCO + Chr(13)+Chr(10)
////					_cLogTeste += Chr(13)+Chr(10)
////
////					_cLogTeste += "Cópia? (1 = Sim) " +  Z00->Z00_COPIA1 + Chr(13)+Chr(10)
////					_cLogTeste += Chr(13)+Chr(10)
////
////					_cLogTeste += "Boleto? (1 = Sim) " +  Z00->Z00_BOLETO + Chr(13)+Chr(10)
////					_cLogTeste += Chr(13)+Chr(10)
////
////
////					While LFTRB->E1_FILIAL == cFil .AND. LFTRB->E1_CLIENTE == cCli .AND. LFTRB->E1_LOJA == cLoj
////						//itens e-mail
////
////						_cLogTeste += "Título: " +  LFTRB->E1_NUM + " - Emissão: " + DtoC(StoD(LFTRB->E1_EMISSAO)) + " - Vencimento: " + DtoC(StoD(LFTRB->E1_VENCTO)) +  Chr(13)+Chr(10)
////
////						AADD( ( oHTML:ValByName( "t1.1" ) ), LFTRB->E1_NUM)
////						AADD( ( oHTML:ValByName( "t1.2" ) ), LFTRB->E1_PARCELA)
////						AADD( ( oHTML:ValByName( "t1.3" ) ), DtoC(StoD(LFTRB->E1_EMISSAO)))
////						AADD( ( oHTML:ValByName( "t1.4" ) ), DtoC(StoD(LFTRB->E1_VENCTO)))
////						AADD( ( oHTML:ValByName( "t1.5" ) ), Transform(LFTRB->E1_VALOR,"@E 9,999,999.99"))
////						AADD( ( oHTML:ValByName( "t1.6" ) ), Transform(LFTRB->E1_SALDO,"@E 9,999,999.99"))
////						AADD( ( oHTML:ValByName( "t1.7" ) ), LFTRB->E1_EMPENH)
////
////
////						If Z00->Z00_COPIA1 == '1'
////							SA3->(dbSetOrder(1))
////							If SA3->(MsSeek(xFilial('SA3')+LFTRB->A1_VEND))
////								//oProcess:cCC := SA3->A3_EMAIL
////
////								_cLogTeste += "Cópia: " +  SA3->A3_EMAIL + Chr(13)+Chr(10)
////
////							EndIf
////						EndIf
////
////						If Z00->Z00_BOLETO == '1'
////							SA1->(dbseek(xfilial("SA1") + LFTRB->E1_CLIENTE + LFTRB->E1_LOJA))
////							If Empty(SA1->A1_BCO1) .or. Empty(SA1->A1_MAGENCI) .or. Empty(SA1->A1_MCONTA)
////								_cLogTeste += "Boleto Vazio - Sem anexo. " + Chr(13)+Chr(10)
////
////								//
////							Else
////								cStartPath :=  ""
////								ODUPLIC := Nil
////								oDuplic:=FWMSPrinter():New(AllTrim(LFTRB->E1_NUM),IMP_PDF,.F.,"\workflow\boletos\",.T.,,@oDuplic,,,,,.f.)
////								oDuplic:cPathPDF := "\workflow\boletos\"
////								FErase("\workflow\boletos\"+AllTrim(LFTRB->E1_NUM) +".pdf" )
////								FErase("\workflow\boletos\"+AllTrim(LFTRB->E1_NUM) +".rel" )
////								//oDuplic := FWMSPrinter():New(AllTrim(LFTRB->E1_NUM),IMP_PDF,.F.,"\workflow\boletos\",.T.,,,,,,,.T.)
////								U_FBBOLTRS(@oDuplic, LFTRB->E1_PREFIXO, LFTRB->E1_NUM, LFTRB->E1_CLIENTE, LFTRB->E1_LOJA)
////								oDuplic:Preview()
////								sleep(2000)
////								oProcess:AttachFile("\workflow\boletos\"+AllTrim(LFTRB->E1_NUM) +".pdf")
////								_cLogTeste += "Boleto Criado e anexado: "  + LFTRB->E1_NUM + Chr(13)+Chr(10)
////
////							EndIF
////						EndIf
////						dbselectarea("LFTRB")
////						// LFTRB->(dbSkip())
////						dbSkip()
////						Endd
////						_cLogTeste += Chr(13)+Chr(10)
////						_cLogTeste += Chr(13)+Chr(10)
////						_cLogTeste += "Iniciando Processo de Envio!" + Chr(13)+Chr(10)
////						_cLogTeste += "FBTRSA02 - Email Enviado para " + cCli + " - " + cLoj + " ."
////						_cLogTeste += Chr(13)+Chr(10)
////						_cLogTeste += Chr(13)+Chr(10)
////						_cLogTeste += Chr(13)+Chr(10)
////						_cLogTeste += Chr(13)+Chr(10)
////
////						cID := oProcess:Start("\workflow\copia")
////
////						oProcess:Free()
////						oProcess:Finish()
////					End

					LFTRB->(dbCloseArea())
				EndIf
				_cLogTeste += "Fim da Regra: " + Z00->Z00_CODIGO + DtoC(Date()) + " - " + Time()  + "  !" + Chr(13)+Chr(10)

				Z00->(dbSkip())
			End

			_cLogTeste += Chr(13)+Chr(10)
			_cLogTeste += "Fim da Rotina!!!!!!!!!!!!!!!!!!!!!" + Chr(13)+Chr(10)
			//MemoWrite("\LogEnvioCobranca\" + DtoS(Date()) + STRTRAN( Time() ,":"  , "-") + ".txt" , _cLogTeste)
			//MemoWrite("LogEnvioCobranca2.txt", _cLogTeste)

			//MemoWrite("LogEnvioCobranca2.txt", _cLogTeste)
			//conout('Fim da execucao')
			//conout("Diognes - Saiu da rotina" + DtoC(Date()) + " - " + Time())
		Else
			//conout('diognes - Pulou rotina.')
		EndIf	//If da correção do BUG
		Return

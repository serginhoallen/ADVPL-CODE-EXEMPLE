#include "protheus.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE 'TOPCONN.CH'
#INCLUDE "RWMAKE.CH"

#Define CRLF Chr(13)+Chr(10)

// ##################################################################################
// LEEF TECNOLOGIA                		                                           ##
// ------------------------------------------------------------------------------- ##
// Referencia: IMPCPG.PRW                                                          ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Nenhum                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | PATRIQUE SANTOS                                   ##
// Data......: 15/05/2020                                                          ##
// Objetivo..: Programa responsavel por ler arquivo .CSV e importar dados para o   ##
//           : contas a pagar                                                      ##
//           : > Chamada via "Outras ações" do Contas a Pagar                      ##
//           : (Importar CSV)                                                      ##
// ##################################################################################

User function IMPCPG()
	Local lOk		:= .F.
	Local aSays 	:= {}
	Local aButtons  := {}

	Private cPerg     := "IMPCPG"
	Private cCadastro := "Importação de títulos"
	Private cGravLog  := ""

	ValidPerg()
	Pergunte(cPerg, .F.)

	aadd(aSays, "Esta rotina permite a Inclusão de títulos no contas a pagar a partir da importação")
	aadd(aSays, "de registros de um arquivo CSV contendo as informações a serem registradas")

	aadd(aButtons, {5, .T., {|| Pergunte(cPerg, .T.)}})
	aadd(aButtons, {1, .T., {|| lOk := .T., FechaBatch()}} )
	aadd(aButtons, {2, .T., {|| FechaBatch() }} )

	FormBatch(cCadastro, aSays, aButtons,,, 560)

	If lOk

		If !File(MV_PAR01)
			MsgBox("Arquivo " + AllTrim(MV_PAR01) + " não foi encontrado. A importação será abortada!", "Atenção", "ALERT")
			Return
		EndIf

		Processa( {|| (CPGLerArq()) }, "Aguarde...", "Lendo Arquivo...", .F. )
	EndIf

Return

Static Function CPGLerArq()
	Local nHandle    := FT_FUse(AllTrim(MV_PAR01))
	Local nLast      := 0
	Local cNumParc   := ""
	Local cErrorLog	 := ""
	Local cErro :=''
	Local aLinha     := {}
	Local aTeste     := {}
	Local aVetor     := {}
	Local lOKReg     := .F.
	local aMsg :={}
	Local nErro := 0
	Private lMsErroAuto := .F.
	Private aBrows      := {}
	Private lAutoErrNoFile := .T. 
	If nHandle = -1
		MsgBox("Erro na abertura do arquivo", "Atenção", "ALERT")
		Return
	EndIf

	If (nLast := FT_FLastRec()) <= 0
		MsgBox("Erro na abertura do arquivo. Arquivo vazio", "Atenção", "ALERT")
		Return
	EndIf

	If !MsgNoYes("Existem " + cValtochar(nLast) + " registros para a importação. Deseja continuar?", cCadastro)
		Return
	EndIf

	FT_FGoTop()
	ProcRegua(nLast)
	CPGLog()

	While !FT_FEof()
		IncProc()

		//E2_NUM;E2_TIPO;E2_NATUREZ;E2_FORNECE;E2_LOJA;E2_EMISSAO;E2_VENCTO;E2_VENCREA;E2_VALOR;E2_VLCRUZ
		aLinha      := StrTokArr2(FT_FReadLn(),";", .T.)
		lMsErroAuto := .F.
		lOKReg      := .F.

		If !(Empty(aLinha)) .And. Len(aLinha) == 10
			ASize(aLinha, 12)
			aTeste := CPGValLin(aLinha)
			If aTeste[1]
				cNumParc := PadR( " ", TamSX3("E2_PARCELA")[01] )
				aVetor   := {}
				aAdd( aVetor, { "E2_NUM"     , aLinha[1]			      , NIL } )
				aAdd( aVetor, { "E2_PARCELA" , cNumParc   		          , NIL } )
				aAdd( aVetor, { "E2_TIPO"    , aLinha[2]			      , NIL } )
				aAdd( aVetor, { "E2_NATUREZ" , aLinha[3]			      , NIL } )
				aAdd( aVetor, { "E2_FORNECE" , aLinha[4]			      , NIL } )
				aAdd( aVetor, { "E2_LOJA"	 , aLinha[5]			      , NIL } )
				aAdd( aVetor, { "E2_EMISSAO" , CtoD(aLinha[6])	          , NIL } )
				aAdd( aVetor, { "E2_VENCTO"	 , CtoD(aLinha[7])	          , NIL } )
				aAdd( aVetor, { "E2_VENCREA" , CtoD(aLinha[8])            , NIL } )
				aAdd( aVetor, { "E2_VALOR"	 , VAL(aLinha[9])			  , NIL } )
				aAdd( aVetor, { "E2_VLCRUZ"	 , VAL(aLinha[10])			  , NIL } )
				MsExecAuto( { |x,y,z| FINA050(x,y,z)} , aVetor,, 3 )
				If lMsErroAuto
					aMsg := getAutoGRLog()
					cErro :=''
					for nErro := 1 to len(aMsg)
						cErro += aMsg[nErro] 
						cErrorLog += cErro
						cErro += CRLF 
					next nErro				
//					aEval(GetAutoGRLog(), {|x| cErrorLog += x + CRLF })
					aLinha[12] := cErro
				else
					aLinha[12] := "Titulo incluido com sucesso"
					lOKReg     := .T.
				EndIf
			Else
				 aLinha[12] := aTeste[2]
			EndIf

		Else
			aLinha     := {"","","","","","","","","","","",""}
			aLinha[12] := "Linha Desconsiderada. Estrutura incorreta."
		EndIf

		aLinha[11] := LoadBitmap(GetResources(), If (lOKReg, "BR_VERDE", "BR_VERMELHO"))

		// Array para a Tela
		//----------------------------------------------
		If MV_PAR02 == 1
			Aadd(aBrows, aLinha)

		ElseIf MV_PAR02 == 2 .And. lOKReg
			Aadd(aBrows, aLinha)

		ElseIf MV_PAR02 == 3 .And. !lOKReg
			Aadd(aBrows, aLinha)
		EndIf
		//----------------------------------------------

		// Grava registro para o log na variavel private
		//----------------------------------------------
		If Len( cErrorLog := FT_FReadLn() + "; " + aLinha[12] ) < 1048000
			cGravLog += (cErrorLog) + CRLF
		EndIf
		//----------------------------------------------

		FT_FSKIP()
	EndDo

	FT_FUSE(AllTrim(MV_PAR01))

	CPGLog()

	If Len(aBrows) > 0
		montaTela()
	Else

		If lOKReg
			MsgBox("Importação realizada com sucesso.", cCadastro, "INFO")

		Else
			MsgBox("Ocorreu algum erro na importação. Verifique o log gerado.", cCadastro, "ALERT")
		EndIf
	EndIf

Return

/*
	[1] E2_NUM
	[2] E2_TIPO
	[3] E2_NATUREZ
	[4] E2_FORNECE
	[5] E2_LOJA
	[6] E2_EMISSAO
	[7] E2_VENCTO
	[8] E2_VENCREA
	[9] E2_VALOR
	[10]E2_VLCRUZ
*/
Static Function CPGValLin(aReg)
	Local lOk     := .T.
	Local cMsgErr := ""
	Local cSeek   := ""

	If Empty(aReg[1]) .AND. lOk
		cMsgErr := "Numero do Titulo Invalido."
		lOk     := .F.
	EndIf
	if lOk
		dbSelectArea("SX5")
		dbSetOrder(1)
		if (!(SX5->(dbSeek(xFilial("SX5")+"05"+aReg[2])))) .or. (Empty(aReg[2]))
			cMsgErr := "Tipo do titulo Invalido."
			lOk     := .F.
		endif
	endif
	if lOk
		DbSelectArea("SED")
		DbSetOrder(1)
		If (!(SED->(DbSeek(xFilial("SED")+aReg[3]))) ) .or. Empty(aReg[3])
			cMsgErr := "Natureza Invalida."
			lOk     := .F.
		EndIf
	endif
	if lOk
		dbSelectArea("SA2")
		dbSetOrder(1)
		If (!(SA2->(DbSeek(xFilial("SA2")+aReg[4])))) .or. Empty(aReg[4])
			cMsgErr := "Fornecedor Invalido."
			lOk     := .F.
		EndIf
	endif
	if lOk
		If Empty(aReg[5])
			cMsgErr := "Loja Invalida."
			lOk     := .F.
		EndIf
	endif
	if lOk
		If Empty(aReg[6])
			cMsgErr := "Data de Emissao Invalida."
			lOk     := .F.
		EndIf
	endif
	if lOk
		If Empty(aReg[7])
			cMsgErr := "Vencimento Nominal Invalido."
			lOk     := .F.
		EndIf
	endif
	if lOk
		If Empty(aReg[8])
			cMsgErr := "Vencimento Real Invalido."
			lOk     := .F.
		EndIf
	endif
	if lOk
		If (Empty(aReg[9]) .OR. (VAL(aReg[9]) <= 0))
			cMsgErr := "Valor Invalido."
			lOk     := .F.
		endIf
	endif
	if lOk
		If (Empty(aReg[10]) .OR. (VAL(aReg[10]) < 0))
			cMsgErr := "Valor moeda nacional Invalido."
			lOk     := .F.
		EndIf
	EndIf
	cSeek := PadR( " "    , TamSX3("E2_PREFIXO")[01] )
	cSeek += PadR( aReg[1], TamSX3("E2_NUM")[01] )
	cSeek += PadR( " "    , TamSX3("E2_PARCELA")[01] )
	cSeek += PadR( aReg[2], TamSX3("E2_TIPO")[01] )
	dbSelectArea("SE2")
	dbSetOrder(1)//E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO
	If SE2->(dbSeek( xFilial("SE2") + cSeek ))
		cMsgErr := "Ja existe um registro com a chave informada"
		lOk     := .F.
	EndIf
Return({lOk, cMsgErr})

Static Function ValidPerg()
	Local aPerg     := {}
	Local aArea     := GetArea()
	Local nX        := 0
	Local nY        := 0
	Local aCpoPerg  := {}

	AADD( aPerg, {'01','Arquivo:'		  ,'','','mv_ch1','C',90,0,,'G','U_CPG_OPEN()','MV_PAR01','','','','','','','','','','','','','','','S','','',''})
	AADD( aPerg, {'02','Mostrar Títulos?' ,'','','mv_ch2','N',01,0,,'C','',            'MV_PAR02','Todos','','','','Importados','','','Não Importados','','','','','','','S','','',''})

	aadd( aCpoPerg, 'X1_ORDEM'   ) // 01
	aadd( aCpoPerg, 'X1_PERGUNT' ) // 02
	aadd( aCpoPerg, 'X1_PERSPA'  ) // 03
	aadd( aCpoPerg, 'X1_PERENG'  ) // 04
	aadd( aCpoPerg, 'X1_VARIAVL' ) // 05
	aadd( aCpoPerg, 'X1_TIPO'    ) // 06
	aadd( aCpoPerg, 'X1_TAMANHO' ) // 07
	aadd( aCpoPerg, 'X1_DECIMAL' ) // 08
	aadd( aCpoPerg, 'X1_PRESEL'  ) // 09
	aadd( aCpoPerg, 'X1_GSC'     ) // 10
	aadd( aCpoPerg, 'X1_VALID'   ) // 11
	aadd( aCpoPerg, 'X1_VAR01'   ) // 12
	aadd( aCpoPerg, 'X1_DEF01'   ) // 13
	aadd( aCpoPerg, 'X1_DEFSPA1' ) // 14
	aadd( aCpoPerg, 'X1_DEFENG1' ) // 15
	aadd( aCpoPerg, 'X1_CNT01'   ) // 16
	aadd( aCpoPerg, 'X1_DEF02'   ) // 17
	aadd( aCpoPerg, 'X1_DEFSPA2' ) // 18
	aadd( aCpoPerg, 'X1_DEFENG2' ) // 19
	aadd( aCpoPerg, 'X1_DEF03'   ) // 20
	aadd( aCpoPerg, 'X1_DEFSPA3' ) // 21
	aadd( aCpoPerg, 'X1_DEFENG3' ) // 22
	aadd( aCpoPerg, 'X1_DEF04'   ) // 23
	aadd( aCpoPerg, 'X1_DEFSPA4' ) // 24
	aadd( aCpoPerg, 'X1_DEFENG4' ) // 25
	aadd( aCpoPerg, 'X1_F3'      ) // 26
	aadd( aCpoPerg, 'X1_PYME'    ) // 27
	aadd( aCpoPerg, 'X1_GRPSXG'  ) // 28
	aadd( aCpoPerg, 'X1_HELP'    ) // 29
	aadd( aCpoPerg, 'X1_PICTURE' ) // 30

	dbSelectArea("SX1")
	dbSetOrder(1)

	For nX := 1 To Len(aPerg)

		If !dbSeek(PADR(cPerg, 10) + aPerg[nX][1])
			RecLock("SX1", .T.)

			For nY := 1 To Len(aPerg[nX])

				If aPerg[nX][nY] <> NIL .And. !Empty(aPerg[nX][nY])
					SX1->(&(aCpoPerg[nY])) := aPerg[nX][nY]
				EndIf
			Next nY
			SX1->X1_GRUPO := PADR(cPerg, 10)
			MsUnlock()
		EndIf
	Next nX

	RestArea( aArea )
Return

User Function CPG_OPEN()
	Local cTipo			:= 'Arquivos .CSV |*.CSV'
	Local cNewPathArq	:= cGetFile( cTipo , 'Selecione o arquivo' )

	IF Empty( cNewPathArq )
		Return
	EndIf

	MV_PAR01 := cNewPathArq
Return .T.

Static Function montaTela()
	Local aCamp    := {' ', 'Numero', 'Tipo', 'Natureza', 'Fornecedor', 'Loja', 'Emissao', 'Vencimento', 'Vencimento Real', 'Valor', 'Valor Moeda', 'Mensagem'}
	Local oSize    := NIL
	Local a2ndRow  := {}

	Private oDlgSt
	Private oBrows

	// ## ------------------------------------------ ##
	oSize := FwDefSize():New(.T.)

	oSize:lLateral := .F.
	oSize:lProp := .T.
	oSize:AddObject("2NDROW", 100, 50, .T., .T.)
	oSize:Process()

	a2ndRow := {oSize:GetDimension("2NDROW","LININI"),;
		oSize:GetDimension("2NDROW","COLINI"),;
		oSize:GetDimension("2NDROW","LINEND"),;
		oSize:GetDimension("2NDROW","COLEND"),;
		oSize:GetDimension("2NDROW","XSIZE"),;
		oSize:GetDimension("2NDROW","YSIZE")}
	// ## ------------------------------------------ ##

	oDlgSt := MSDialog():New(oSize:aWindSize[1],oSize:aWindSize[2],oSize:aWindSize[3],oSize:aWindSize[4],cCadastro,,,.F.,,,,,,.T.,,,.T. )
	oBrows := TCBrowse():New(a2ndRow[1],a2ndRow[2],a2ndRow[5],a2ndRow[6],,aCamp,{10,25,25,25,25,25,45,45,50,35,40,150},oDlgSt,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )

	oBrows:SetArray(aBrows)

	oBrows:bLine := {||{ aBrows[oBrows:nAt,11],aBrows[oBrows:nAt,01],aBrows[oBrows:nAT,02],aBrows[oBrows:nAT,03],;
		aBrows[oBrows:nAT,04],aBrows[oBrows:nAT,05],aBrows[oBrows:nAT,06],aBrows[oBrows:nAT,07],;
		aBrows[oBrows:nAT,08],aBrows[oBrows:nAT,09],aBrows[oBrows:nAT,10],aBrows[oBrows:nAT,12] ;
		} }

	oBrows:Refresh()

	oDlgSt:bInit := {|| EnchoiceBar(oDlgSt,{|| oDlgSt:End() }, {|| oDlgSt:End()}, , /*aBotoes*/)}
	oDlgSt:Activate(,,,.T.)
Return

Static Function CPGLog()
	Local cArqLog := ""
	Local nPos    := 0

	If Empty(cGravLog)
		cGravLog := ( Replicate( "-", 128 ) ) + CRLF
		cGravLog += ( Replicate( " ", 128 ) ) + CRLF
		cGravLog += ( UPPER(cCadastro) ) + CRLF
		cGravLog += ( Replicate( " ", 128 ) ) + CRLF
		cGravLog += ( Replicate( "-", 128 ) ) + CRLF
		cGravLog += ( " " ) + CRLF
		cGravLog += ( "Dados Ambiente" ) + CRLF
		cGravLog += ( " --------------------" ) + CRLF
		cGravLog += ( "Empresa / Filial...:" + cEmpAnt + "/" + cFilAnt ) + CRLF
		cGravLog += ( "Nome Empresa.......:" + Capital( AllTrim( GetAdvFVal( "SM0", "M0_NOMECOM", cEmpAnt + cFilAnt, 1, "" ) ) ) ) + CRLF
		cGravLog += ( "Nome Filial........:" + Capital( AllTrim( GetAdvFVal( "SM0", "M0_FILIAL" , cEmpAnt + cFilAnt, 1, "" ) ) ) ) + CRLF
		cGravLog += ( "DataBase...........:" + DtoC( dDataBase ) ) + CRLF
		cGravLog += ( "Data / Hora Ínicio.:" + DtoC( Date() )  + " / " + Time() ) + CRLF
		cGravLog += ( "Environment........:" + GetEnvServer()  ) + CRLF
		cGravLog += ( "StartPath..........:" + GetSrvProfString( "StartPath", "" ) ) + CRLF
		cGravLog += ( "RootPath...........:" + GetSrvProfString( "RootPath" , "" ) ) + CRLF
		cGravLog += ( "Versão.............:" + GetVersao(.T.) ) + CRLF
		cGravLog += ( "Usuário............:" + __cUserId + " " +  cUserName ) + CRLF
		cGravLog += ( "Computer Name......:" + GetComputerName() ) + CRLF
		cGravLog += ( Replicate( "-", 128 ) ) + CRLF
		cGravLog += ( " " ) + CRLF
		cGravLog += ( Replicate( "-", 128 ) ) + CRLF
		cGravLog += ( Replicate( "-", 128 ) ) + CRLF

	Else
		cGravLog += ( Replicate( "-", 128 ) ) + CRLF
		cGravLog += ( Replicate( "-", 128 ) ) + CRLF
		cGravLog += ( "Data / Hora Final.:" + DtoC( Date() ) + " / " + Time() ) + CRLF
		cGravLog += ( Replicate( "-", 128 ) ) + CRLF

		nPos    := RAT(".", MV_PAR01)
		cArqLog := If(nPos==0, MV_PAR01, SUBSTR(MV_PAR01, 1, nPos-1))

		MemoWrite(cArqLog+dToS(Date())+"_"+StrTran(Time(), ':', '-')+".log", cGravLog)
	EndIf
Return

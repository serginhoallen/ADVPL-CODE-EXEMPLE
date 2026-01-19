#Include "Protheus.ch"
#Include "RwMake.ch"
#Include "TbiConn.ch"
#INCLUDE "FWCOMMAND.CH"
#Include "TopConn.ch"

#Define STR_PULA    Chr(13)+Chr(10)

//-------------------------------------------------------------------
/*/{Protheus.doc} 
  Importação de Pedido de Venda Ondacom 
@author  Henrique Martins
@since   date
@version version
/*/
//-------------------------------------------------------------------
User Function CFFATA02()

	Local  oFont 	:= TFont():New('Calibri',10,-14,.T.,.T.,,,,,.F.)

	private npanel  := 1,;
		odlg, obmp1, obmp2, oget,;
		nopca  := 0,;
		cfile  := space(255),;
		ctype  := "todos arquivos  | *.CSV "

	private _lProcErr := .f.
	Private cPerg   := "CFFATA02"

	define dialog odlg from 000,000 to 320,480 title oemtoansi('IMPORTAÇÂO PV - ONDACOM') pixel

	@ 035, 050 to 140, 230 of odlg pixel
	@ 000, 050 bitmap obmp1 resname "aplogo" of odlg size 100,200 noborder  when .f. pixel
	@ 000, 000 bitmap obmp2 resname "login"  of odlg size 050,155 noborder  when .f. pixel

// Usando o método New
	oSay:= TSay():New(C(040),C(065),{||"> > >  A T E N Ç Ã O < < < " },odlg,,oFont,,;
		,,.T.,CLR_RED,CLR_WHITE,250,20)

	oSay:= TSay():New(C(060),C(045),{||"Este programa irá efetuar a Importação"},odlg,,oFont,,;
		,,.T.,CLR_BLUE,CLR_WHITE,250,20)

	oSay:= TSay():New(C(070),C(045),{||"dos Itens Pedido de Venda."  },odlg,,oFont,,;
		,,.T.,CLR_BLUE,CLR_WHITE,250,20)

	@ 120,070 msget oget var cfile size 125,10 pixel of odlg
	@ 120,200 button oemtoansi("...") size 15,10 pixel of odlg action _Param(@cfile)

	define sbutton from  145, 170 type 1 action (nopca := 1, odlg:end()) when !empty(cfile) enable pixel of odlg
	define sbutton from  145, 200 type 2 action (nopca := 0, odlg:end()) enable pixel of odlg
	activate dialog odlg centered

	if nopca == 1

		if MsgYesNo( "Confirma Processamento?","Arquivo:" + alltrim( cfile ))

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verificar data do ultimo fechamento em SX6.                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			If Pergunte(cPerg,.T.)

				Processa( { || _ProcArq( alltrim( cfile )  ) }, "Montando a leitura", "Aguarde" )

			EndIf
		Endif

	endif
Return

/*/
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
	±±³funcion   ³ _ProcArq ³ autor ³  Henrique Martins     ³ data ³19/07/13  ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
	±±³descrip.  ³ leitura de arquivo .csv e importação do Iventário p/ sis-  ³±±
	±±³          ³ tema microsiga, lenvando em conta parametros definidos pelo³±±
	±±³          ³ cliente													  				  ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³ uso      ³ generico                                                   ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³parametros³                                                            ³±±
	±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function _ProcArq(cfile)
	Local _aDados   := {}
	Local    _cCodPr := ""
	Local    _cDocInv:= ""
	Local    _I := 0

	Private  _aErros   := {}
	Private aLogDet    := {}
	Private aLogTitle	:= {}
	Private  _cErros   := ''
	Private  nQTErro   := 0
// LOG DE ERROS     10         17                  16                 07        10           10           8          15
	Aadd( _aErros, { 'COLUNA 01       ','DESCRICAO COLUNA 01            ','DESCRICAO DO ERRO                    ' })
	Aadd( _aErros, { '=-=-=-----------','=-=-==-=-----------------------','=-=-=-=------------------------------' })

//Efetuando Abertura do Arquivo Csv
	Ft_FUse( cFile )
	ProcRegua( Ft_FLastRec() )
	FT_FGOTOP()

	_nCont := 1
	While !FT_FEOF()

		Incproc("Analisando dados ... ")

		// Lendo a linha
		_cLinha := FT_FREADLN()

		// Separando a linha do arquivo em array
		AADD( _aDados,Separa(_cLinha,";",.T.))

		// Próximo Registro
		FT_FSKIP()
		_nCont++

	Enddo

// Fechando o arquivo binário
	FT_FUSE()

	_nReg := 0

	IF _nCont > 0

		//Processa( {|| LerCSV( _aDados, _nReg ) },  "Lendo Arquivo e gerando os Pedidos de Venda... ", "Aguarde" )
		aLogDet := LerCSV( _aDados, _nReg )

	Endif

	IF nQtERRO > 0
		For _I := 1 TO LEN(_aErros)
			_cErros += PADL(_aErros[_i][1],06) + '|' + PADL(_aErros[_i][2],15) + '|' + PADL(_aErros[_i][3],40) + '|' + CRLF
		Next

		EECVIEW( _cErros )
	ENDIF

	IF Len(aLogDet) > 0
		IF msgyesno("Importação Finalizada. Deseja Imprimir o Log ?")

			fMakeLog(	{ aLOGDET }			          ,;	//Array que contem os Detalhes de Ocorrencia de Log
			aLOGTITLE             ,;	//Array que contem os Titulos de Acordo com as Ocorrencias
			NIL			          ,;	//Pergunte a Ser Listado
			.T.			          ,;	//Se Havera "Display" de Tela
			CriaTrab( NIL , .F. ) ,;	//Nome Alternativo do Log
			oEmToAnsi("LOG DE OCORRENCIAS IMPORTAÇÂO PEDIDOS")		,;	//Titulo Alternativo do Log
			"M"																			,;	//Tamanho Vertical do Relatorio de Log ("P","M","G")
			"P"																			,;	//Orientacao do Relatorio ("P" Retrato ou "L" Paisagem )
			NIL																			,;	//Array com a Mesma Estrutura do aReturn
			.F.																	   	     ;	//Se deve Manter ( Adicionar ) no Novo Log o Log Anterior
			)
		Endif
	Endif

Return

Static Function LerCSV( _aDados, _nReg )

	Local nTamFile, nTamLin, cBuffer, nBtLidos, _lint, _ultlint
	Local coluna     := {}
	Local oOk   := LoadBitmap(GetResources(),"LBOK")
	Local oNo   := LoadBitmap(GetResources(),"LBNO")
	Local oBmp
	Local oLbx
	Local _lContProc := .f.
	Local nX     := 0
	Local _cQuery := ""
	Local _cQuery1 := ""
	Local _lInsert := .T.
	Local _cErros := ""

	Private _aDiver     := {}
	Private aHeader     := {}
	Private aItens      := {}
	Private aLine       := {}
	Private aItem       := {}
	Private aCab        := {}
	Private nAtual := 0
	Private nTotal := 0
	Private aLogDet := {}

	Private lProcessa := .T.
	Private lImpCab   := .T.

	Private _cTipoPed := MV_PAR01
	Private _cCondPgo := MV_PAR02
	Private _cNaturez := MV_PAR03
	Private _cUfPrest := MV_PAR04
	Private _cMunPre  := MV_PAR05
	Private _cMenNota := Alltrim(MV_PAR06)
	Private _Obs      := ""

// Array com os dados a serem enviados pela MsExecAuto() para gravação automática da capa do bem 

	//ProcRegua( _nReg )
// Incluindo itens

	// execauto após validação //
	_nCount := Len(_aDados)

//Conta quantos registros existem, e seta no tamanho da régua
	Count To nTotal
	ProcRegua(_nCount)

	_Obs := "TRANSFERENCIA ENTRE FILIAIS: "

	For nX := 2 to Len(_aDados)

		If Len(_aDados[nX]) < 12
			MsgAlert("Arquivo com estrutura inválida!!!")
			Return(aLogDet)
		EndIf

		_cCodCli   := PADL(UPPER(ALLTRIM(_ADADOS[nX][01])),6,"0")
		_cCliLoj   := Strzero(val(_ADADOS[nX][02]),2)
		_nQtdVen   := VAL(_ADadoS[nX][03])
		_nVlrUnit  := IF( Val( _aDados[nX][04]) <> 0, Val(strtran(_aDados[nX][04],",",".")), 0.00)  // Preço Unitário
		_nVlrTot   := IF( Val( _aDados[nX][05]) <> 0, Val(strtran(_aDados[nX][05],",",".")), 0.00)  // Preço Unitário
		_cCc       := UPPER(Alltrim(_ADADOS[nX][06]))
		_cCtaItem  := UPPER(Alltrim(_ADADOS[nX][07]))
		_cTes      := UPPER(Alltrim(_ADADOS[nX][08]))
		_cProduto  := UPPER(Alltrim(_ADADOS[nX][09]))

		If !EMPTY(UPPER(Alltrim(_ADADOS[nX][10])))
			_Obs       += UPPER(Alltrim(_ADADOS[nX][10])) +' - '+ UPPER(Alltrim(_ADADOS[nX][11])) + ' Data: ' + _ADADOS[nX][12] + ' Peso: ' + alltrim(_ADADOS[nX][13]) + ' Quantidade:' + alltrim(_ADADOS[nX][14]) +', '
		EndIf

		If _cTipoPed == 2 // Transferencia

			_lInsert := .T.

			DbSelectArea("SA2")
			SA2->(DbSetORder(1))
			If !(SA2->(DbSeek(xFilial("SA2")+PadR(_cCodCli, tamsx3('A2_COD') [1])+PadR(_cCliLoj, tamsx3('A2_LOJA') [1]))))
				AADD(aLogDet   ,"Linha: "+cValToChar(nX)+" "+_cCodCli+" - "+"Cliente não cadastrado!")
				_lInsert := .F.
			EndIf

			DbSelectArea("CTT")
			CTT->(DbSetORder(1))
			CTT->(DbGotop())
			If !(CTT->(DbSeek(xFilial("CTT")+PadR(_cCc, tamsx3('C1_CC') [1]))))
				AADD(aLogDet   ,"Linha: "+cValToChar(nX)+" "+_cCc+" - "+"Centro de custo inválido ou não cadastrado!")
				_lInsert := .F.
			EndIf

			DbSelectArea("SB1")
			SB1->(DbSetOrder(1))
			SB1->(DbGotop())
			If !(SB1->(DbSeek(xFilial("SB1")+PadR(_cProduto, tamsx3('B1_COD') [1]))))
				AADD(aLogDet   ,"Linha: "+cValToChar(nX)+" "+_cProduto+" - "+"Produto inválido ou não cadastrado!")
				_lInsert := .F.
			EndIf

			DbSelectArea("SF4")
			SF4->(DbSetOrder(1))
			SF4->(DbGotop())
			If !(SF4->(DbSeek(xFilial("SF4")+PadR(_cTes, tamsx3('F4_CODIGO') [1]))))
				AADD(aLogDet   ,"Linha: "+cValToChar(nX)+" "+_cTes+" - "+"TES inválido ou não cadastrado!")
				_lInsert := .F.
			EndIf

			DbSelectArea("CTD")
			CTD->(DbSetOrder(1))
			CTD->(DbGotop())
			If !(CTD->(DbSeek(xFilial("CTD")+PadR(_cCtaItem, tamsx3('CTD_ITEM') [1]))))
				AADD(aLogDet   ,"Linha: "+cValToChar(nX)+" "+_cCtaItem+" - "+"Item Conta inválido ou não cadastrado!")
				_lInsert := .F.
			EndIf

			If _nQtdVen == 0 .or. _nVlrUnit == 0 .or. _nVlrTot == 0
				AADD(aLogDet   ,"Linha: "+cValToChar(nX)+" - "+"Quantidade, Vlr unitário ou Valor Total estão zerados!")
				_lInsert := .F.
			EndIf

			// Gera Pedido
			If _lInsert .and. Len(aLogDet) == 0

				aCab       := {}
				Aadd(aCab,{_cCodCli,_cCliLoj,_cCondPgo,_cNaturez,_cUfPrest,_cMunPre,_Obs,"B",_cMenNota})

				Aadd(aItem,{_nQtdVen,_nVlrUnit,_nVlrTot,_cCc,_cCtaItem,_cTes,_cProduto})

				SA2->(Dbclosearea())
				CTT->(Dbclosearea())
				SB1->(Dbclosearea())
				SF4->(Dbclosearea())
				CTD->(Dbclosearea())

			EndIf


		ElseIf _cTipoPed == 1 // Devolução

			_lInsert := .F.

			DbSelectArea("SA1")
			SA1->(DbSetORder(1))
			If !(SA1->(DbSeek(xFilial("SA1")+PadR(_cCodCli, tamsx3('A1_COD') [1])+PadR(_cCliLoj, tamsx3('A1_LOJA') [1]))))
				AADD(aLogDet   ,"Linha: "+cValToChar(nX)+" "+_cCodCli+" - "+"Cliente não cadastrado!")
				_lInsert := .F.
			EndIf

			DbSelectArea("CTT")
			CTT->(DbSetORder(1))
			CTT->(DbGotop())
			If !(CTT->(DbSeek(xFilial("CTT")+PadR(_cCc, tamsx3('C1_CC') [1]))))
				AADD(aLogDet   ,"Linha: "+cValToChar(nX)+" "+_cCc+" - "+"Centro de custo inválido ou não cadastrado!")
				_lInsert := .F.
			EndIf

			DbSelectArea("SB1")
			SB1->(DbSetOrder(1))
			SB1->(DbGotop())
			If !(SB1->(DbSeek(xFilial("SB1")+PadR(_cProduto, tamsx3('B1_COD') [1]))))
				AADD(aLogDet   ,"Linha: "+cValToChar(nX)+" "+_cProduto+" - "+"Produto inválido ou não cadastrado!")
				_lInsert := .F.
			EndIf

			DbSelectArea("SF4")
			SF4->(DbSetOrder(1))
			SF4->(DbGotop())
			If !(SF4->(DbSeek(xFilial("SF4")+PadR(_cTes, tamsx3('F4_CODIGO') [1]))))
				AADD(aLogDet   ,"Linha: "+cValToChar(nX)+" "+_cTes+" - "+"TES inválido ou não cadastrado!")
				_lInsert := .F.
			EndIf

			DbSelectArea("CTD")
			CTD->(DbSetOrder(1))
			CTD->(DbGotop())
			If !(CTD->(DbSeek(xFilial("CTD")+PadR(_cCtaItem, tamsx3('CTD_ITEM') [1]))))
				AADD(aLogDet   ,"Linha: "+cValToChar(nX)+" "+_cCtaItem+" - "+"Item Conta inválido ou não cadastrado!")
				_lInsert := .F.
			EndIf

			If _nQtdVen == 0 .or. _nVlrUnit == 0 .or. _nVlrTot == 0
				AADD(aLogDet   ,"Linha: "+cValToChar(nX)+" "+_cCodCli+" - "+"Quantidade, Vlr unitário ou Valor Total estão zerados!")
				_lInsert := .F.
			EndIf

			// Gera Pedido
			If _lInsert .and. Len(aLogDet) == 0

				aCab       := {}
				Aadd(aCab,{_cCodCli,_cCliLoj,_cCondPgo,_cNaturez,_cUfPrest,_cMunPre,_Obs,"D",_cMenNota})
				Aadd(aItem,{_nQtdVen,_nVlrUnit,_nVlrTot,_cCc,_cCtaItem,_cTes,_cProduto})

				SA1->(Dbclosearea())
				CTT->(Dbclosearea())
				SB1->(Dbclosearea())
				SF4->(Dbclosearea())
				CTD->(Dbclosearea())

			EndIf

		EndIf

	NEXT  nX

	If Len(aItem) > 0 .and. Len(aLogDet) == 0

		CFGERPV(aItem,aCab)

		aItem       := {}
		aCab        := {}

	EndIf

Return(aLogDet)

Static Function _Param(cfile)

	cfile    := UPPER(cGetFile(  "Arquivos CSV (*.csv) |*.csv|", "",,,.T.,,.F.))
	_lReproc := .f.
	aItProc  := {}

Return

Static Function CFGERPV(aItem,aCab)
	Local i := 0
	Local lRetorno := .T.

	Private lMsHelpAuto := .f. // Determina se as mensagens de help devem ser direcionadas para o arq. de log
	Private lMsErroAuto := .f. // Determina se houve alguma inconsistência na execução da rotina

	aHeader     := {}
	aItens      := {}
	aLine       := {}

	// DADOS DO CABEÇALHO
	//AAdd(aHeader, {"C5_NUM", cNum, NIL}) // REMOVER PARA GERAÇÃO DE NUMERAÇÃO AUTOMÁTICA PELA ROTINA
	AAdd(aHeader, {"C5_TIPO", aCab[1][8], NIL})
	AAdd(aHeader, {"C5_CLIENTE", aCab[1][1], NIL})
	AAdd(aHeader, {"C5_LOJACLI", aCab[1][2], NIL})
	AAdd(aHeader, {"C5_RECISS" , "2", NIL})
	AAdd(aHeader, {"C5_NATUREZ", aCab[1][4], NIL})
	AAdd(aHeader, {"C5_MUNPRES", aCab[1][6], NIL})
	AAdd(aHeader, {"C5_ESTPRES", aCab[1][5], NIL})
	AAdd(aHeader, {"C5_CONDPAG", aCab[1][3], NIL})
	AAdd(aHeader, {"C5_ZZOBS", aCab[1][7] +'-'+ aCab[1][9], NIL})

	For i := 1 to Len(aItem)

		aLine := {}

		// DADOS DOS ITENS
		AAdd(aLine, {"C6_PRODUTO", aItem[i][7], NIL})
		AAdd(aLine, {"C6_ITEM", padl(i,2,"0"), NIL})
		AAdd(aLine, {"C6_QTDVEN", aItem[i][1], NIL})
		AAdd(aLine, {"C6_PRCVEN", aItem[i][2], NIL})
		AAdd(aLine, {"C6_VALOR", aItem[i][3], NIL})
		AAdd(aLine, {"C6_QTDLIB", aItem[i][1], NIL})
		AAdd(aLine, {"C6_TES", aItem[i][6], NIL})
		AAdd(aLine, {"C6_CC", aItem[i][4], NIL})
		AAdd(aLine, {"C6_ITEMCTA", aItem[i][5], NIL})
		AAdd(aLine, {"C6_XDTIMPV", DDATABASE, NIL})
		AAdd(aItens, aLine)

	Next i++

	MsExecAuto({|x, y, z| MATA410(x, y, z)}, aHeader, aItens, 3)

	If lMsErroAuto
		lRetorno := .F.
		MostraErro()
	Else
		MsgInfo("Pedido Gerado Com Sucesso!!!")
	ENDIF

Return(lRetorno)

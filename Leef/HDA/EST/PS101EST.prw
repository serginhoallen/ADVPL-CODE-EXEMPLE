#Include 'Protheus.ch'
#Include 'rwmake.ch'

/*
Ezequiel Pianegonda
17/10/2016
Tela de apontamento HDA
*/
User Function PS101EST()
Local aButtons:={}
Private _oOk  := LoadBitmap(GetResources(), "BR_VERDE" )
Private _oNo  := LoadBitmap(GetResources(), "BR_VERMELHO" )
Private _oDlg := Nil
Private _oPanelTop:= Nil
Private _oPanelAll:= Nil
Private _oOP:= Nil
Private _cOP:= Space(13)
Private _oRot:= Nil
Private _cRot:= Space(2)
Private _oOperac:= Nil
Private _cOperac:= Space(2)
Private _oQtd:= Nil
Private _nQtd:= 1
Private _oEtiq:= Nil
Private _cEtiq:= Space(10)
Private _oBrw:= Nil
Private _aDados:= {{.F.,"","","","","",""}}
Private _cPrd:= ""

Private _nQuant := 0
Private _oQuant := Nil
Private _nQUJE  := 0
Private _oQUJE  := Nil


//Aadd( aButtons, {"REIMPE", {|| U_FB103EST(_cOP)}, "Reimpressão Etiq...", "Reimpressão Etiq." , {|| .T.}} )    
// CHama tela para reimpressão das etiquetas geradas na CB0 para a OP  		
Aadd( aButtons, {"REIMPE", {|| U_FB104EST(_cOP)}, "Reimpressão Etiq...", "Reimpressão Etiq." , {|| .T.}} )


//@ -15,-15 BUTTON oBtn PROMPT "..." SIZE 1,1 PIXEL OF oDlg           

_oDlg:= MSDIALOG():New(000, 000, 450, 850, "Apontamento HDA",,,,,,,,,.T.)
_oDlg:lMaximized:= .T.

_oPanelTop:= TPanel():New(0, 0, "", _oDlg,,,,,, 00, 030)
_oPanelTop:align:= CONTROL_ALIGN_TOP

_oPanelAll:= TPanel():New(0, 0, "", _oDlg,,,,,, 00, 030)
_oPanelAll:align:= CONTROL_ALIGN_ALLCLIENT

@ 013, 010 SAY "OP" SIZE 55, 07 OF _oPanelTop PIXEL
@ 010, 020 MSGET _oOP VAR _cOP F3 "SC2" VALID ValidOP() SIZE 060, 010 WHEN .T. PIXEL OF _oPanelTop

@ 013, 100 SAY "Roteiro" SIZE 55, 07 OF _oPanelTop PIXEL
@ 010, 125 MSGET _oRot VAR _cRot F3 "SZ3" VALID ValidRot() SIZE 030, 010 WHEN .T. PIXEL OF _oPanelTop

@ 013, 180 SAY "Operação" SIZE 55, 07 OF _oPanelTop PIXEL
@ 010, 210 MSGET _oOperac VAR _cOperac VALID ValidOper() SIZE 020, 010 WHEN .T. PIXEL OF _oPanelTop

@ 013, 250 SAY "Quant." SIZE 55, 07 OF _oPanelTop PIXEL
@ 010, 270 MSGET _oQtd VAR _nQtd VALID Positivo(_nQtd) PICTURE "@e 999,999.9999" SIZE 040, 010 WHEN .F. PIXEL OF _oPanelTop

@ 013, 340 SAY "Etiqueta" SIZE 55, 07 OF _oPanelTop PIXEL
@ 010, 365 MSGET _oEtiq VAR _cEtiq VALID LeEtiq(_cEtiq) PICTURE "@!" SIZE 060, 010 WHEN .T. PIXEL OF _oPanelTop

@ 013, 440 SAY "Quant. OP" SIZE 55, 07 OF _oPanelTop PIXEL
@ 010, 470 MSGET _oQuant VAR _nQuant PICTURE "@E 999,999,999,999.99999" SIZE 060, 010 WHEN .F. PIXEL OF _oPanelTop

@ 013, 540 SAY "Qtd. Produzida" SIZE 55, 07 OF _oPanelTop PIXEL
@ 010, 580 MSGET _oQUJE VAR _nQUJE PICTURE "@E 999,999,999,999.99999" SIZE 060, 010 WHEN .F. PIXEL OF _oPanelTop

_oBrw:= TCBrowse():New(20, 01, 285, 115, , {'', 'Produto', 'Descrição', 'Etiqueta', 'Lote', 'Y', 'Z'}, {10, 50, 150, 50, 50, 50, 50}, _oPanelAll,,,,,{||},,,,,,,.F.,,.T.,,.F.,,,)
_oBrw:Align:= CONTROL_ALIGN_ALLCLIENT
_oBrw:SetArray(_aDados)
AtuBrw()
_oBrw:bLDblClick:= {|| _aDados[_oBrw:nAt, 01]:= .F., _aDados[_oBrw:nAt, 04]:= ""}


ACTIVATE MSDIALOG _oDlg ON INIT (EnchoiceBar(_oDlg, {|| IIF(ValidaBrw(), (Processa({|| Aponta()})), )},{|| _oDlg:End()},,@aButtons)) CENTERED

//ACTIVATE MSDIALOG oDlg ON INIT  (EnchoiceBar(oDlg,   {||lOk:=.T.,oDlg:End()},{||oDlg:End()},,@aButtons))

Static Function Aponta()
Local lRet:= .T.
Local nX:= 0
Local aSH6:= {}
Local aItens:= {}
Local aItem:= {}
Local dDtIni
Local cHrIni
Local dDtFin
Local cHrFin

lMSErroAuto:= .F.
lMsHelpAuto:= .F.

ProcRegua(Len(_aDados)+1)

dbSelectArea("SC2")
dbSetOrder(1)
dbSeek(xFilial("SC2")+_cOP)

dbSelectArea("SB1")
dbSetOrder(1)
dbSeek(xFilial("SB1")+SC2->C2_PRODUTO)

dbSelectArea("SH6")
dbSetOrder(1)

aSH6:= {}
/*
cHrFin := StrTran(Alltrim(Str(Somahoras(Time(),"00:01:00"))),".",":")
If Len(cHrFin) == 2
	cHrFin += ":00"
ELseIf Len(cHrFin) == 4
	cHrFin += "0"
EndIf	
*/
cHrFin := fSomaHora(Time()) // Soma hora atual + 1 minuto

AADD(aSH6, {"H6_OP"     , _cOP														   	, NIL})
AADD(aSH6, {"H6_PRODUTO", SC2->C2_PRODUTO												, NIL})
AADD(aSH6, {"H6_OPERAC" , _cOperac														, NIL})
AADD(aSH6, {"H6_LOCAL"  , SC2->C2_LOCAL													, NIL})

AADD(aSH6, {"H6_DATAINI", dDataBase													   	, NIL})
AADD(aSH6, {"H6_HORAINI", Left(Time(), 5)												, NIL})
AADD(aSH6, {"H6_DATAFIN", dDataBase													   	, NIL})

//AADD(aSH6, {"H6_HORAFIN", Left(Time(), 3)+Soma1(SubStr(Time(), 4, 2))					, NIL})
AADD(aSH6, {"H6_HORAFIN",  cHrFin                                                       , NIL}) // Soma 1 minuto

AADD(aSH6, {"H6_QTDPROD", 1																, NIL})

// Variaveis utilizadas na chamada do FB103EST - Impressao de etiquetas
dDtIni := dDataBase
cHrIni := Left(Time(), 5)
dDtFin := dDataBase
			
Begin Transaction
lMSErroAuto:= .F.
lMsHelpAuto:= .F.
// Chamada alterada para depois do MATA241 - Bruno TRS - 19-12-16
// MSExecAuto({|x, y| MATA681(x, y)}, aSH6, 3)
IncProc("")
If lMsErroAuto
	DisarmTransaction()
	MostraErro()
	lRet:= .F.
Else

	aCab:= {{"D3_TM"      , "510"           , NIL},;
			{"D3_EMISSAO" , dDataBase       , NIL}} 
	aItens := {}
	For nX:= 1 To Len(_aDados)
		dbSelectArea("SB1")
		dbSetOrder(1)
		dbSeek(xFilial("SB1")+_aDados[nX, 2])

		dbSelectArea("SD3")

		//aItens := {}

		//aCab:= {{"D3_TM"      , "510"           , NIL},;
				//{"D3_EMISSAO" , dDataBase       , NIL}}
		aItem:={{"D3_COD"     , _aDados[nX, 2]  , NIL},;
				{"D3_UM"      , SB1->B1_UM      , NIL},; 
				{"D3_QUANT"   , 1               , NIL},;
				{"D3_LOCAL"   , SC2->C2_LOCAL   , NIL},;
				{"D3_OP"      , _cOP            , NIL},;
				{"D3_NUMLOTE" , _aDados[nX, 6]  , NIL},;
				{"D3_TRT" , 	"1"		        , NIL},;
				{"D3_LOTECTL" , _aDados[nX, 5]  , NIL}}

		AADD(aItens, aItem)							
		
	Next nX
	lMSErroAuto:= .F.
	lMsHelpAuto:= .F. 
	MSExecAuto({|x, y, z| MATA241(x, y, z)}, aCab, aItens, 3)
	IncProc("")
	If lMsErroAuto
		DisarmTransaction()
		MostraErro()
		lRet:= .F.
		//Exit				
	EndIf
	//Next nX
EndIf
End Transaction


// Se nao gerou erros no EXECAUTO MATA241
If lRet	

	lMSErroAuto:= .F.
	lMsHelpAuto:= .F.		
	//MSExecAuto({|x, y| MATA681(x, y)}, aSH6, 3) //fabbio		
	If lMsErroAuto
		DisarmTransaction()
		MostraErro()			
	ELse			
		// Adicionado por Bruno Silva - TRS 01/12/16 - Solicitado por Claudio Gualdi
		// Chama rotina de impressão de etiqueta		
	//	U_FB103EST(_cOP,SC2->C2_PRODUTO, _cOperac, "  ", dDtIni,cHrIni,dDtFin,cHrFin,SH6->(RecNo())) FABBIO		
	EndIf	
				
	//_cOP:= Space(13)
	//_cRot:= Space(2)
	//_cOperac:= Space(2)
	_aDados:= {{.F.,"","","","","",""}}
	_oBrw:Set
	AtuBrw()
	ValidOper()	
EndIf

Return lRet

/*/{Protheus.doc} fSomaHora
Função que soma um minuto na hora passada por parâmetro
@type function
@author Bruno Silva
@since 04/01/2017
@version 1.0
@param cHoraAtu, character, (Descrição do parâmetro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/Static Function fSomaHora(cHoraAtu)
	Local cHoraRet := Left(cHoraAtu, 3)+Soma1(SubStr(cHoraAtu, 4, 2))
	
	If SubStr(cHoraRet,4,2) == "60"
		cHoraRet := Soma1(SubStr(cHoraAtu, 1, 2)) + ":00"
	EndIf
	
	If SubStr(cHoraRet,1,2) == "24"
		cHoraRet := "00:00"
	EndIf	
Return cHoraRet

/*
Ezequiel Pianegonda
17/10/2016
Atualização do browser principal
*/
Static Function AtuBrw(lDados)
Local aArea:= GetArea()
Local nX:= 0
Local nQtd:= 0

If lDados
	_aDados := {}
	
	SZ3->(dbSetOrder(1))
	If SZ3->(dbSeek(xFilial("SZ3")+SC2->C2_PRODUTO+_cRot+_cOperac))
		Do While !SZ3->(EOF()) .AND. xFilial("SZ3")+SC2->C2_PRODUTO+_cRot+_cOperac == SZ3->Z3_FILIAL+SZ3->Z3_COD+SZ3->Z3_ROT+SZ3->Z3_OPERAC
			If SZ3->Z3_OPERAC == _cOperac
				SB1->(dbSetOrder(1))
				If SB1->(dbSeek(xFilial("SB1")+SZ3->Z3_COMPON))
					//nQtd := nGetQtd(SC2->C2_PRODUTO, SB1->B1_COD)
					// Alterado por Bruno Silva (TRS) 27/12/16
					nQtd := 1
					For nX:= 1 To nQtd*_nQtd 
						AADD(_aDados, {.F., SZ3->Z3_COMPON, SB1->B1_DESC, "", "", "", ""})
					Next nX
					//SG1->(dbSetOrder(1))
					//If SG1->(dbSeek(xFilial("SG1")+SC2->C2_PRODUTO+SB1->B1_COD))
					//	For nX:= 1 To SG1->G1_QUANT*_nQtd
					//		AADD(_aDados, {.F., SZ3->Z3_COMPON, SB1->B1_DESC, "", "", "", ""})
					//	Next nX
					//EndIf
				EndIf
			EndIf
			SZ3->(dbSkip())
		EndDo
		
	EndIf
	
	If Len(_aDados) == 0
		_aDados:= {{.F.,"","","","","",""}}
	EndIf
EndIf

_oBrw:SetArray(_aDados)
_oBrw:bLine:= {|| {IIF(_aDados[_oBrw:nAt, 01], _oOk, _oNo),;
				  _aDados[_oBrw:nAt, 02],;
				  _aDados[_oBrw:nAt, 03],;
				  _aDados[_oBrw:nAt, 04],;
				  _aDados[_oBrw:nAt, 05],;
				  _aDados[_oBrw:nAt, 06],;
				  _aDados[_oBrw:nAt, 07]}}
_oBrw:Refresh()

RestArea(aArea)
Return
/*
Ezequiel Pianegonda
03/11/2016
Valida a operação informada
*/
Static Function ValidOper()
AtuBrw(.T.)
_oEtiq:SetFocus()
Return .T.
/*
Ezequiel Pianegonda
17/10/2016
Valida o roteiro informado
*/
Static Function ValidRot()
Local lRet:= .T.

SZ3->(dbSetOrder(1))
If !SZ3->(dbSeek(xFilial("SZ3")+SC2->C2_PRODUTO+_cRot))
	lRet:= .F.
	MsgInfo("Roteiro não encontrado")
EndIf

AtuBrw(.T.)

Return lRet
/*
Ezequiel Pianegonda
17/10/2016
Efetua a leitura da etiqueta e seta o item correspondente
*/
Static Function LeEtiq(cEtq)
Local lRet:= .F.
Local nX:= 0
Local lAchou:= .F.
Local nPos:= 0
Local lTodos:= .T.

lTodos:= .T.
For nX:= 1 To Len(_aDados)
	lTodos:= lTodos .AND. _aDados[nX, 1]
Next nX

If lTodos
	lRet:= .T.
	_cEtiq:= Space(10)
ElseIf Empty(cEtq)
	lRet:= .T.
Else
	CB0->(dbSetOrder(1))
	SB1->(dbSetOrder(1))
	If CB0->(dbSeek(xFilial("CB0")+cEtq))
		
		nPos:= ASCAN(_aDados, {|x| x[4] == cEtq})
		If nPos == 0
			lAchou:= .F.
			For nX:= 1 To Len(_aDados)
				If Empty(_aDados[nX, 4]) .AND. Alltrim(_aDados[nX, 2]) == Alltrim(CB0->CB0_CODPRO) .AND. !lAchou
				
					SB1->(dbSeek(xFilial("SB1") + CB0->CB0_CODPRO ))
									
					_aDados[nX, 1]:= .T.
					_aDados[nX, 4]:= CB0->CB0_CODETI
					If SB1->B1_RASTRO == "S"
						_aDados[nX, 5]:= CB0->CB0_LOTE
						_aDados[nX, 6]:= CB0->CB0_SLOTE
					Else
						_aDados[nX, 5]:= ""
						_aDados[nX, 6]:= ""
					EndIf	
					lAchou:= .T.
				EndIf
			Next nX
			If !lAchou
				MsgInfo("Item não encontrado")
			EndIf
		Else
			MsgInfo("Etiqueta já utilizada")
		EndIf
		
		AtuBrw(.F.)
	Else
		MsgInfo("Etiqueta não encontrada")
	EndIf
	
	lTodos:= .T.
	For nX:= 1 To Len(_aDados)
		lTodos:= lTodos .AND. _aDados[nX, 1]
	Next nX
	If lTodos
		lRet:= .T.
		_cEtiq:= Space(10)
		
		// Se estiver no ultimo item, chama ação do botão OK
		IIF(ValidaBrw(), (Processa({|| Aponta()})), )
		
	EndIf
	
	ValidOP()
	
EndIf

Return lRet
/*
Ezequiel Pianegonda
17/10/2016
Validação do browser antes do apontamento
*/
Static Function ValidaBrw()
	Local lRet:= .T.
	Local nX:= 0
	
	For nX:= 1 To Len(_aDados)
		If !_aDados[nX, 1]
			lRet:= .F.
		EndIf
	Next nX
	
	If !lRet
		MsgInfo("Faltam etiquetas a serem lidas para esta OP, verifique.")
	EndIf

Return lRet
/*
Ezequiel Pianegonda
17/10/2016
Valida a ordem de produção informada pelo usuário
*/
Static Function ValidOP()
Local lRet:= .T.
Local aArea:= GetArea()

SC2->(dbSetOrder(1))
If SC2->(dbSeek(xFilial("SC2")+_cOP))
	_cPrd:= SC2->C2_PRODUTO	
	_nQuant := SC2->C2_QUANT
	_nQUJE  := SC2->C2_QUJE	
	SB1->(dbSetOrder(1))
	If SB1->(dbSeek(xFilial("SB1")+SC2->C2_PRODUTO))
		If SB1->B1_TIPO $ GetMV("ML_TPAPONT")
			_oQtd:bWhen:= {|| .T.}
		Else
			_nQtd:= 1
			_oQtd:bWhen:= {|| .F.}
		EndIf
		/*
		If SB1->B1_TIPO == "PA"
			If SB1->B1_RASTRO != "N"
				If SB1->B1_LOCALIZ != "N"
				Else
					lRet:= .F.
					MsgInfo("Produto PA sem endereçamento, verifique")
				EndIf
			Else
				lRet:= .F.
				MsgInfo("Produto PA sem rastreabilidade, verifique")
			EndIf
		ElseIf SB1->B1_TIPO == "PI"
			If SB1->B1_HNUMSER == "N"
				If SB1->B1_LOCALIZ == "N"
					If SB1->B1_RASTRO != "L"
					Else
						lRet:= .F.
						MsgInfo("Produto PI precisa ter rastreabilidade por lote")
					EndIf
				Else
					lRet:= .F.
					MsgInfo("Produto PI não devem possuir endereçamento")
				EndIf 
			Else
				//lRet:= .F.
				//MsgInfo("Produto PI necessita de geração do número de série")
			EndIf
		Else
			lRet:= .F.
			MsgInfo("Tipo do produto inválido, apenas produtos PA e PI podem ser apontados")
		EndIf
		*/
	Else
		lRet:= .F.
		MsgInfo("Produto não encontrado")
	EndIf
Else
	lRet:= .F.
	MsgInfo("OP não encontrada")
EndIf

RestArea(aArea)
Return lRet

/*
Ezequiel Pianegonda
19/12/2016
Valida de o componente existe na estrutura
*/
Static Function nGetQtd(cProd, cComp)
Local nRet:= 0
Local aArea:= GetArea()
Local aSB1:= SB1->(GetArea())
Local aSG1:= SG1->(GetArea())
Local cEst:= ""

Private nEstru:= 0

ESTRUT2(cProd, 1, "ESTRU")

ESTRU->(dbGoTop())

Do While !ESTRU->(EOF())
	If ESTRU->COMP == cComp
		SG1->(dbSetOrder(1))
		If SG1->(dbSeek(xFilial("SG1")+ESTRU->CODIGO+ESTRU->COMP))
			nRet:= SG1->G1_QUANT
		EndIf
		lRet:= .T.
	EndIf
	
	ESTRU->(dbSkip())
EndDo

FIMESTRUT2("ESTRU", cEst)

RestArea(aSB1)
RestArea(aSG1)
RestArea(aArea)
			
Return nRet
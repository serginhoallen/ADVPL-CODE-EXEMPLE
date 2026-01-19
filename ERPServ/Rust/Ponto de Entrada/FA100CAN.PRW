#include "Rwmake.ch"

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºPrograma  ³FA100CAN  º Autor ³ Emerson Natali     º Data ³  21/08/2002 º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºDescricao ³ Ponto de Entrada após a gravação dos Dados na Movimentacao º±±
±±º          ³ Bancaria Cancelamento a Pagar e/ou a Receber               º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/

User Function FA100CAN(paramixb)
If SM0->M0_CODIGO <> "04" .AND. SM0->M0_CODIGO <> "05"// George - Ananse
	_cBanco := GETMV("RST_BCO")
	_lFlag  := .F.
	
	If SE5->E5_BANCO == _cBanco
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Declaracao de Variaveis                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Private _cGrpD, _cCtaD, _cStaD, _cGrupo, _cConta
		Private _cDesc1, _cDesc2, _cDesc3, _cDesc4, _cDesc5, _cDesc6
		Private _dData, _nValor, _cHist
		
		_cGrpD := Space(10)
		_cDesc4:= ""
		_cCtaD := Space(10)
		_cDesc5:= ""
		_cStaD := Space(10)
		_cDesc6:= ""
		
		_dData := Ctod("")
		_nValor:= 0
		_cHist := Space(60)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Criacao da Interface                                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 050,122 To 300,800 Dialog oRUST04A Title OemToAnsi("Movimentacao Controle de CAIXA")
		
		// Quadro Informacoes
		@ 013,010 To 105,330 Title OemToAnsi("Informações")
		@ 020,015 Say OemToAnsi("Grupo")     Size 35,8
		@ 019,117 Say OemToAnsi("Conta")     Size 25,8
		@ 019,230 Say OemToAnsi("Sub Conta") Size 35,8
		@ 030,015 Get _cGrpD F3 "SZA" Size 76,10 valid _fGrupo()
		@ 045,015 Say _cDesc1 size 80,08 Object OGrpo
		@ 030,117 Get _cCtaD F3 "ZB1" Size 76,10 valid _fConta()
		@ 045,117 Say _cDesc2 size 80,08 Object OCtao
		@ 030,230 Get _cStaD F3 "ZC1" Size 76,10 valid _fSbConta()
		@ 045,230 Say _cDesc3 size 80,08 Object OSbco
		
		_dData  := SE5->E5_DATA
		_nValor := SE5->E5_VALOR
		_cHist  := ALLTRIM(SE5->E5_HISTOR)+ "/" + ALLTRIM(SE5->E5_BENEF)
		
		@ 065,017 Say OemToAnsi("Data")      Size 25,10
		@ 065,055 Get _dData  Size 76,10  Picture "@D" when .F.
		@ 065,190 Say OemToAnsi("Valor")     Size 25,10
		@ 065,230 Get _nValor Size 76,10  Picture "@E 999,999,999.99" when .F.
		@ 085,018 Say OemToAnsi("Historico") Size 35,10
		@ 085,055 Get _cHist  Size 250,10 valid naovazio()
		
		// Botoes
		//@ 110,255 BmpButton Type 1 Action Processa({|| _fMovim()},"Movimentacao")
		@ 110,255 BmpButton Type 1 Action( _fMovim(),Close(oRUST04A))
		//     @ 110,290 BmpButton Type 2 Action Close(oRUSAT04A)
		
		// Ativa Dialog
		Activate Dialog oRUST04A Centered valid _fFechar()
		
	endif
endif
Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºPrograma  ³_fMovim() ºAutor  ³Emerson Natali      º Data ³  23/08/2002 º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºDesc.     ³ Efetua a gravacao da Movimentacao no                       º±±
±±º          ³ SZD (Movimentos das Contas) e Atualiza Saldo SZE           º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºUso       ³ Controle de CAIXA                                          º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

Static Function _fMovim()

dbSelectArea("SZD")
If Reclock("SZD",.T.)
	Begin Transaction
	ZD_FILIAL  := xFilial()
	ZD_GRUPO   := _cGrpD
	ZD_CONTA   := _cCtaD
	ZD_SBCONTA := _cStaD
	ZD_DATA    := _dData
	ZD_HISTORI := _cHist
	If SE5->E5_RECPAG == "P" .And. SE5->E5_SITUACAO == "C"
		ZD_TIPOMOV := "E"
	ElseIf SE5->E5_RECPAG == "R" .And. SE5->E5_SITUACAO == "E"
		ZD_TIPOMOV := "E"
	ElseIf SE5->E5_RECPAG == "R" .And. SE5->E5_SITUACAO == "C"
		ZD_TIPOMOV := "S"
	ElseIf SE5->E5_RECPAG == "P" .And. SE5->E5_SITUACAO == "E"
		ZD_TIPOMOV := "S"
	Endif
	//ZD_TIPOMOV := Iif(SE5->E5_RECPAG   == "P","E","S")
	ZD_VALOR   := _nValor
	End Transaction
	MsUnlock()
EndIf
//RUSAT
U_RUST04X1(SZD->ZD_GRUPO,SZD->ZD_CONTA,SZD->ZD_SBCONTA,;   
SZD->ZD_TIPOMOV,SZD->ZD_DATA,SZD->ZD_VALOR)				//U_CAIXA04X1
_lFlag := .T.

//Close(oCAIXA04A)

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºPrograma  ³_fFechar()ºAutor  ³Emerson Natali      º Data ³  23/08/2002 º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºDesc.     ³ Validação dos Campos Grupo/Conta/Sub-Conta no Cancelamento º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºUso       ³ Controle de RUSAT                                          º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function _fFechar()

if empty(_cGrpD) .or. empty(_cCtaD) .or. empty(_cStaD) .or. empty(_cHist)
	alert("Falta preencher os Campos Obrigatorios")
	Return(.F.)
elseif _lFlag == .F.
	alert("Somente a Operação de Inclusão é permitida quando Movimenta")
	Return(.F.)
endif

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºPrograma  ³_fGrupo ()ºAutor  ³Emerson Natali      º Data ³  23/08/2002 º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºDesc.     ³ Validação do Campo Grupo                                   º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºUso       ³ Controle de CAIXA                                          º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function _fGrupo()

DbSelectArea("SZA")
DbSetOrder(1)
If !(DbSeek(xFilial("SZA")+_cGrpD))
	alert(OemToAnsi("Nao existe Grupo"))
	Return(.F.)
else
	_cDesc1 := SZA->ZA_DESCRI
	//   @ 045,015 Say _cDesc1
	OGrpo:SetText(_cDesc1)
EndIf
OGrpo:Refresh()
Return(.T.)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºPrograma  ³_fConta ()ºAutor  ³Emerson Natali      º Data ³  23/08/2002 º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºDesc.     ³ Validação do Campo Conta                                   º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºUso       ³ Controle de CAIXA                                          º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function _fConta()

DbSelectArea("SZB")
DbSetOrder(2)
If !(DbSeek(xFilial("SZB")+_cGrpD+_cCtaD))
	alert(OemToAnsi("Nao existe Amarração Grupo/Conta"))
	Return(.F.)
else
	_cDesc2 := SZB->ZB_DESCRI
	//   @ 045,117 Say _cDesc2
	OCtao:SetText(_cDesc2)
EndIf
OCtao:Refresh()

Return(.T.)
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºPrograma  ³_fSbConta()ºAutor ³Emerson Natali      º Data ³  23/08/2002 º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºDesc.     ³ Validação do Campo Sub-Conta                               º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºUso       ³ Controle de CAIXA                                          º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function _fSbConta()

DbSelectArea("SZC")
DbSetOrder(2)
If !(DbSeek(xFilial("SZC")+_cCtaD+_cStaD))
	alert(OemToAnsi("Nao existe Amarração Conta/Sub-Conta"))
	Return(.F.)
else
	_cDesc3 := SZC->ZC_DESCRI
	//   @ 045,230 Say _cDesc3
	OSbco:SetText(_cDesc3)
EndIf
OSbco:Refresh()

Return(.T.)

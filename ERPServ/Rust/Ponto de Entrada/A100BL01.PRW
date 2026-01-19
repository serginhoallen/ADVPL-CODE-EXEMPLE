#include "Rwmake.ch"

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºPrograma  ³A100BL01  º Autor ³ Emerson Natali     º Data ³  21/08/2002 º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºDescricao ³ Ponto de Entrada após a gravação dos Dados na Movimentacao º±±
±±º          ³ Bancaria Transferencia                                     º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
User Function A100BL01()

If SM0->M0_CODIGO <> "04" .AND. SM0->M0_CODIGO <> "05"          // George - Ananse OU YAN 17/11/ 2016
	_cBanco := GETMV("RST_BCO")
	_lFlag  := .F.
	
	If PARAMIXB[1] == _cBanco .or. PARAMIXB[5] == _cBanco
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Declaracao de Variaveis                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Private _cGrpD, _cCtaD, _cStaD, _cGrupo, _cConta
		Private _cDesc1, _cDesc2, _cDesc3, _cDesc4, _cDesc5, _cDesc6
		Private _dData, _nValor, _cHist
		
		_cGrpD := Space(10)
		_cDesc1:= ""
		_cCtaD := Space(10)
		_cDesc2:= ""
		_cStaD := Space(10)
		_cDesc3:= ""
		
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
		@ 045,015 Say _cDesc1 size 80,08 object OGrpo
		@ 030,117 Get _cCtaD F3 "ZB1" Size 76,10 valid _fConta()
		@ 045,117 Say _cDesc2 size 80,08 object OCtao
		@ 030,230 Get _cStaD F3 "ZC1" Size 76,10 valid _fSbConta()
		@ 045,230 Say _cDesc3 size 80,08 object OSbco
		
		_dData  := SE5->E5_DATA
		_nValor := SE5->E5_VALOR
		_cHist  := ALLTRIM(SE5->E5_HISTOR)+ "/" + ALLTRIM(SE5->E5_BENEF)
		_cHist  := _cHist + Space(60-Len(_cHist))
		
		@ 065,017 Say OemToAnsi("Data")      Size 25,10
		@ 065,055 Get _dData  Size 76,10  Picture "@D" when .F.
		@ 065,190 Say OemToAnsi("Valor")     Size 25,10
		@ 065,230 Get _nValor Size 76,10  Picture "@E 999,999,999.99" when .F.
		@ 085,018 Say OemToAnsi("Historico") Size 35,10
		@ 085,055 Get _cHist  Size 250,10 valid naovazio()
		
		// Botoes
		//@ 110,255 BmpButton Type 1 Action Processa({|| _fTrans(),"Transferencia"})
		@ 110,255 BmpButton Type 1 Action( _fTrans(),Close(oRUST04A))
		
		// Ativa Dialog
		Activate Dialog oRUST04A Centered valid _fFechar()
		
	endif
endif
Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºPrograma  ³_fTrans() ºAutor  ³Emerson Natali      º Data ³  23/08/2002 º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºDesc.     ³ Efetua a gravacao dos Dados da Transferencia no arquivo    º±±
±±º          ³ SZD (Movimentos das Contas) e Atualiza Saldo SZE           º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºUso       ³ Controle de RUSAT                                          º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

Static Function _fTrans()

dbSelectArea("SZD")
If Reclock("SZD",.T.)
	Begin Transaction
	ZD_FILIAL  := xFilial()
	ZD_GRUPO   := _cGrpD
	ZD_CONTA   := _cCtaD
	ZD_SBCONTA := _cStaD
	ZD_DATA    := _dData
	ZD_HISTORI := _cHist
	ZD_TIPOMOV := iif(PARAMIXB[1] == _cBanco,"S","E")
	ZD_VALOR   := _nValor
	End Transaction
	MsUnlock()
EndIf
//CAIXINHA
U_RUST04X1(SZD->ZD_GRUPO,SZD->ZD_CONTA,SZD->ZD_SBCONTA,;  
SZD->ZD_TIPOMOV,SZD->ZD_DATA,SZD->ZD_VALOR)        //U_CAIXA04X1

_lFlag := .T.

//Close(oRUSAT04A)

_fRelt()

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºPrograma  ³A100BL01  ºAutor  ³Microsiga           º Data ³  09/06/02   º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºUso       ³ AP6                                                        º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function _fRelt()

// Declara variaveis
Local  oFont14, oFont14N, oFont14S, oPrn
Local  nLin, nX , nTotal
Local  lBold, lUnderL, lPixel, lPrint

lBold  := .t.
lUnderL:= .t.
lPixel := .t.
lPrint := .f.
nLin   := 3000

// Define fontes
oFont14  := TFont():New("Times New Roman",,14,,.f.,,,,,.f.)
oFont14N := TFont():New("Times New Roman",,14,,.t.,,,,,.f.)
oFont14S := TFont():New("Times New Roman",,14,,.f.,,,,,.t.)

// Instancia objeto
oPrn   := TMSPrinter():New(OemToAnsi("Transfêria Bancária"))
// Define formato da pagina - LandScape
oPrn:SetPortrait()

oPrn:EndPage()
oPrn:StartPage()
nLin:= 0
nX  := 0

//cBitMap := "rust.bmp"
oPrn:Box(150,060,1200,2800)
//oPrn:SayBitmap(175,060,cBitMap,200,100)
oPrn:Say(0175,0750,OemToAnsi("ENTRADAS"),oFont14N,50)
oPrn:Say(0175,1450,OemToAnsi("Data"),oFont14N,50)
oPrn:Say(0175,1650,Transform(SE5->E5_DATA,"@E 99/99/9999"),oFont14,50)
oPrn:Line(0300,0060,0300,2800)

oPrn:Say(0375,0250,OemToAnsi("Origem :"),oFont14N,50)
oPrn:Say(0375,0450,PARAMIXB[1]+"/"+PARAMIXB[2],oFont14,50)
DbSelectArea("SA6")
DbSetOrder(1)
DbSeek(xFilial("SA6")+PARAMIXB[1])
oPrn:Say(0375,0750,SA6->A6_NOME,oFont14,50)

oPrn:Say(0475,0250,OemToAnsi("Destino:"),oFont14N,50)
oPrn:Say(0475,0450,PARAMIXB[5]+"/"+PARAMIXB[6],oFont14,50)
DbSelectArea("SA6")
DbSetOrder(1)
DbSeek(xFilial("SA6")+PARAMIXB[5])
oPrn:Say(0475,0750,SA6->A6_NOME,oFont14,50)

oPrn:Line(0560,0060,0560,2800)
oPrn:Say(0650,0250,OemToAnsi("Historico:"),oFont14N,50)
oPrn:Say(0700,0250,PARAMIXB[13],oFont14,50)
oPrn:Line(0950,0060,0950,2800)
oPrn:Say(1050,0250,OemToAnsi("Beneficiario:"),oFont14N,50)
oPrn:Say(1050,0550,PARAMIXB[12],oFont14,50)
oPrn:Say(1050,1450,OemToAnsi("Valor Total:"),oFont14N,50)
oPrn:Say(1050,1750,Transform(PARAMIXB[10],"@E 9,999,999,999.99"),oFont14N,50)

// Exibe spool de impressao
oPrn:Preview()

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºPrograma  ³_fFechar()ºAutor  ³Emerson Natali      º Data ³  23/08/2002 º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºDesc.     ³ Validação dos Campos Grupo/Conta/Sub-Conta no Cancelamento º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºUso       ³ Controle de CAIXA                                          º±±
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

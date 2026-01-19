#include "Rwmake.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRUSAT04   บ Autor ณEmerson Natali      บ Data ณ15/07/2002   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณPrograma de manutencao dos movimentos do caixinha.          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณRust Engenharia                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
User Function RUSAT04()

Private _aStru 
Private _aCpo
Private _Tmp1
Private _cPerg    := "RUAT04"
Private cCadastro := "Movimentos"
Private cDelFunc  := ".t." 
Private aRotina   := { 	{"Pesquisar"     ,"AxPesqui"     ,0,1} ,;
												{"Visualizar"    ,"AxVisual"     ,0,2} ,;
												{"Transfer๊ncia" ,"U_RUSAT04A()" ,0,3} ,;
												{"Saldos"        ,"U_RUSAT05()"  ,0,3} ,;
												{"Caixa Resumo"  ,"U_RUSAT04B()" ,0,3} ,;
												{"Extratos"      ,"U_RUSAT04C()" ,0,3} ,;
												{"Recแlculo"     ,"U_RUSAT04D()" ,0,3} ,;
												{"Legenda"       ,"U_RUSAT04G()" ,0,3} }

Private _aCores   := {	{ 'ZD_TIPOMOV == "E" .and.   Empty(ZD_GRP_DES)' , 'BR_VERDE'   },;
												{ 'ZD_TIPOMOV == "S" .and.   Empty(ZD_GRP_DES)' , 'BR_VERMELHO'},;
												{ 'ZD_TIPOMOV == "S" .and. ! Empty(ZD_GRP_DES)' , 'BR_AMARELO' },;
												{ 'ZD_TIPOMOV == "E" .and. ! Empty(ZD_GRP_DES)' , 'BR_AZUL'    } }

dbSelectArea("SZD")
dbSetOrder(1)

mBrowse( 6,1,22,75,"SZD",,,,,,_aCores)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRUSAT04A  บAutor  ณLuiz Alexandre      บ Data ณ18/08/2002   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza transferencia entre sub contas.                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณRust Engenharia                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function RUSAT04A()

Private _cGrpO, _cCtaO, _cStaO, _cGrpD, _cCtaD, _cStaD, _cGrupo, _cConta
Private _cDesc1, _cDesc2, _cDesc3, _cDesc4, _cDesc5, _cDesc6
Private _dData, _nValor, _cHist

_cGrpO := Space(10)
_cDesc1:= ""
_cCtaO := Space(10)
_cDesc2:= ""
_cStaO := Space(10)
_cDesc3:= ""

_cGrpD := Space(10)
_cDesc4:= ""
_cCtaD := Space(10)
_cDesc5:= ""
_cStaD := Space(10)
_cDesc6:= ""

_dData := Ctod("")
_nValor:= 0
_cHist := Space(60)

//Criacao da interface
@ 117,122 To 496,800 Dialog oRUSAT04A Title OemToAnsi("Transfer๊ncia de Valores")

// Quadro Origem
@ 015,010 To 055,330 Title OemToAnsi("Origem")
@ 022,015 Say OemToAnsi("Grupo")     Size 35,8
@ 022,117 Say OemToAnsi("Conta")     Size 25,8
@ 022,230 Say OemToAnsi("Sub Conta") Size 35,8
@ 032,015 Get _cGrpO F3 "SZA" Size 76,10 valid _fGrupoO()
@ 045,015 Say _cDesc1 size 80,8 Object OGrpo
@ 032,117 Get _cCtaO F3 "ZB1" Size 76,10 valid _fContaO()
@ 045,117 Say _cDesc2 size 80,8 Object OCtao
@ 032,230 Get _cStaO F3 "ZC1" Size 76,10 valid _fSbContaO()
@ 045,230 Say _cDesc3 size 80,8 Object OSbco

// Quadro Destino
@ 063,010 To 105,330 Title OemToAnsi("Destino")
@ 070,015 Say OemToAnsi("Grupo")     Size 35,8
@ 069,117 Say OemToAnsi("Conta")     Size 25,8
@ 069,230 Say OemToAnsi("Sub Conta") Size 35,8
@ 080,015 Get _cGrpD F3 "SZA" Size 76,10 valid _fGrupoD()
@ 095,015 Say _cDesc1 size 80,8 Object OGrpd
@ 080,117 Get _cCtaD F3 "ZB1" Size 76,10 valid _fContaD()
@ 095,117 Say _cDesc2 size 80,8 Object OCtad
@ 080,230 Get _cStaD F3 "ZC1" Size 76,10 valid _fSbContaD()
@ 095,230 Say _cDesc3 size 80,8 Object OSbcd

// Quadro Informacoes
@ 114,012 To 162,330 Title OemToAnsi("Informa็๕es")
@ 131,017 Say OemToAnsi("Data")      Size 25,10
@ 147,018 Say OemToAnsi("Historico") Size 35,10
@ 130,190 Say OemToAnsi("Valor")     Size 25,10
@ 130,055 Get _dData  Size 76,10  Picture "@D"
@ 130,230 Get _nValor Size 76,10  Picture "@E 999,999,999.99"
@ 147,055 Get _cHist  Size 250,10

// Botoes
@ 170,255 BmpButton Type 1 Action (RUSAT04AA(),Close(oRUSAT04A))
//@ 170,290 BmpButton Type 2 Action Close(oRUSAT04A)

// Ativa Dialog
Activate Dialog oRUSAT04A Centered

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ_fGrupoO()บAutor  ณEmerson Natali      บ Data ณ  23/08/2002 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida็ใo do Campo Grupo                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณRust Engenharia                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function _fGrupoO()

DbSelectArea("SZA")
DbSetOrder(1)

If !(DbSeek(xFilial("SZA")+_cGrpO))
	alert(OemToAnsi("Nao existe Grupo"))
	Return(.F.)
Else
	_cDesc1 := SZA->ZA_DESCRI
  OGrpo:SetText(_cDesc1)
EndIf

OGrpo:Refresh()

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ_fContaO()บAutor  ณEmerson Natali      บ Data ณ  23/08/2002 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida็ใo do Campo Conta                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณRust Engenharia                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function _fContaO()

DbSelectArea("SZB")
DbSetOrder(2)

If !(DbSeek(xFilial("SZB")+_cGrpO+_cCtaO))
	alert(OemToAnsi("Nao existe Amarra็ใo Grupo/Conta"))
	Return(.F.)
Else
	_cDesc2 := SZB->ZB_DESCRI
	OCtao:SetText(_cDesc2)
EndIf

OCtao:Refresh()

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ_fSbConta()บAutor ณEmerson Natali      บ Data ณ  23/08/2002 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida็ใo do Campo Sub-Conta                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณRust Engenharia                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function _fSbContaO()

DbSelectArea("SZC")
DbSetOrder(2)
If !(DbSeek(xFilial("SZC")+_cCtaO+_cStaO))
   alert(OemToAnsi("Nao existe Amarra็ใo Conta/Sub-Conta"))
	 Return(.F.)
Else
   	_cDesc3 := SZC->ZC_DESCRI
  	OSbco:SetText(_cDesc3)
EndIf

OSbco:Refresh()

Return(.T.)

/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑบPrograma  ณ_fGrupoD()บAutor  ณEmerson Natali      บ Data ณ  23/08/2002 บฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑบDesc.     ณ Valida็ใo do Campo Grupo                                   บฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑบUso       ณ Controle de Caixa                                          บฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/
Static Function _fGrupoD()

DbSelectArea("SZA")
DbSetOrder(1)
If !(DbSeek(xFilial("SZA")+_cGrpD))
	alert(OemToAnsi("Nao existe Grupo"))
	Return(.F.)
else
	_cDesc1 := SZA->ZA_DESCRI
	//   @ 095,015 Say _cDesc1
	OGrpd:SetText(_cDesc1)
EndIf
OGrpd:Refresh()

Return(.T.)

/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑบPrograma  ณ_fContaD()บAutor  ณEmerson Natali      บ Data ณ  23/08/2002 บฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑบDesc.     ณ Valida็ใo do Campo Conta                                   บฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑบUso       ณ Controle de Caixa                                          บฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/
Static Function _fContaD()

DbSelectArea("SZB")
DbSetOrder(2)
If !(DbSeek(xFilial("SZB")+_cGrpD+_cCtaD))
	alert(OemToAnsi("Nao existe Amarra็ใo Grupo/Conta"))
	Return(.F.)
else
	_cDesc2 := SZB->ZB_DESCRI
	//   @ 095,117 Say _cDesc2
	OCtad:SetText(_cDesc2)
EndIf
OCtad:Refresh()

Return(.T.)
/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑบPrograma  ณ_fSbContaD()บAutorณEmerson Natali      บ Data ณ  23/08/2002 บฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑบDesc.     ณ Valida็ใo do Campo Sub-Conta                               บฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑบUso       ณ Controle de Caixa                                          บฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/
Static Function _fSbContaD()

DbSelectArea("SZC")
DbSetOrder(2)
If !(DbSeek(xFilial("SZC")+_cCtaD+_cStaD))
	alert(OemToAnsi("Nao existe Amarra็ใo Conta/Sub-Conta"))
	Return(.F.)
else
	_cDesc3 := SZC->ZC_DESCRI
	//   @ 095,230 Say _cDesc3
	OSbcd:SetText(_cDesc3)
EndIf
OSbcd:Refresh()

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRUSAT04   บAutor  ณMicrosiga           บ Data ณ  08/26/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RUSAT04AA()

// Declara variaveis
Local _nI
_nI   := 1

// Grava registro de origem
For _nI := 1 to 2
	
	// Seleciona arquivo de movimentos
	DbSelectArea("SZD")
	If Reclock("SZD",.T.)
		Begin Transaction
		SZD->ZD_FILIAL  := xFilial("SZD")
		SZD->ZD_GRUPO   := iif(_nI == 1,_cGrpO,_cGrpD)
		SZD->ZD_CONTA   := iif(_nI == 1,_cCtaO,_cCtaD)
		SZD->ZD_SBCONTA := iif(_nI == 1,_cStaO,_cStaD)
		SZD->ZD_DATA    := _dData
		SZD->ZD_HISTORI := _cHist
		SZD->ZD_GRP_DES := iif(_nI == 1,_cGrpD,_cGrpO)
		SZD->ZD_CTA_DES := iif(_nI == 1,_cCtaD,_cCtaO)
		SZD->ZD_SCT_DES := iif(_nI == 1,_cStaD,_cStaO)
		SZD->ZD_TIPOMOV := iif(_nI == 1,"S","E")
		SZD->ZD_VALOR   := _nValor
		MsUnlock()
		U_RUSAT04X1(SZD->ZD_GRUPO,SZD->ZD_CONTA,SZD->ZD_SBCONTA,;
		SZD->ZD_TIPOMOV,SZD->ZD_DATA,SZD->ZD_VALOR)
		End Transaction
		
	EndIf
	
Next _nI

// Atualiza Saldo da chave
//Close(oRUSAT04A)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRUSAT04   บAutor  ณMicrosiga           บ Data ณ  08/26/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function RUSAT04X1(_cGrupo,_cConta,_cSConta,_cTipo,_dIni,_nValor)

Local _nSalant
Local _lFirst
Local _nSalatu 

_nSalatu := 0
_nSalant := 0
_lFirst  := .f.

// _cGrupo    - Grupo de Contas
// _Conta     - Conta
// _cSConta   - Sub Conta
// _cTipo     - Tipo (E - Entrada / S - Saida)
// _dIni      - Data do Movimento
// _nValor    - Valor

// Atualiza o saldo da chave
DbSelectArea("SZE")
DbSetOrder(2)

If DbSeek(xFilial("SZE")+_cGrupo+_cConta+_cSConta+Dtos(_dIni),.t.)
	
	//Salva saldos anteriores e atuais na chave
	_nSalant := SZE->ZE_SALATU	
	_nSalatu := Iif(_cTipo == "E",SZE->ZE_SALATU + _nValor,SZE->ZE_SALATU - _nValor) 
	
	// Realiza alteracao do saldo encontrado
	If RecLock("SZE",.f.)
		SZE->ZE_SALANT := _nSalant
		SZE->ZE_SALATU := _nSalatu
	    MsUnlock()
	EndIf
    
    //Salva saldo anterior na proxima data
    _nSalant := SZE->ZE_SALATU
    
    //Proxima data da chave
	DbSkip()
	
	//Atualiza saldo nas datas posteriores
	While !Eof() .and. SZE->ZE_GRUPO+SZE->ZE_CONTA+SZE->ZE_SBCONTA == _cGrupo+_cConta+_cSConta
 		If RecLock("SZE",.f.)	
			SZE->ZE_SALANT := _nSalant
			SZE->ZE_SALATU := Iif(_cTipo == "E",SZE->ZE_SALATU+_nValor,SZE->ZE_SALATU-_nValor )
			MsUnlock()
			_nSalant := SZE->ZE_SALATU
		Endif
        DbSelectArea("SZE")		
		DbSkip()
    Enddo
	
// Caso saldo nao exista
Else
	
	// Localiza saldo anterior
	While ! Bof()
		DbSkip(-1)
		If (SZE->ZE_GRUPO+SZE->ZE_CONTA+SZE->ZE_SBCONTA == _cGrupo+_cConta+_cSConta .and.;
			Dtos(ZE_DATA) <= Dtos(_dIni))
			_nSalant := SZE->ZE_SALATU
			Exit
		EndIf
	EndDo
	
	// Cria saldo para periodo novo
	DbSelectArea("SZE")
	If RecLock("SZE",.t.)
		SZE->ZE_FILIAL  := xFilial()
		SZE->ZE_GRUPO   := _cGrupo
		SZE->ZE_CONTA   := _cConta
		SZE->ZE_SBCONTA := _cSConta
		SZE->ZE_DATA    := _dIni
		SZE->ZE_SALATU  := Iif(_cTipo == "E",_nValor+_nSalant,_nSalant-_nValor)
		SZE->ZE_SALANT  := _nSalant
		MsUnLock()
	EndIf
	
	// Apos gravar registro vai para o proximo
	_nSalant          := SZE->ZE_SALATU
	DbSkip()
	
	While ! Eof() .and. SZE->ZE_GRUPO+SZE->ZE_CONTA+SZE->ZE_SBCONTA == ;
		_cGrupo+_cConta+_cSConta
		
		// Realiza alteracao do saldo
		If RecLock("SZE",.f.)
			// Saldo atual e anterior    
			
			SZE->ZE_SALANT := _nSalant
			SZE->ZE_SALATU := Iif(_cTipo == "E",SZE->ZE_SALATU+_nValor,SZE->ZE_SALATU-_nValor )
			_nSalant        := SZE->ZE_SALATU
			MsUnLock()
		EndIf
		
		// Proximo registro
		DbSelectArea("SZE")
		DbSetOrder(2)
		DbSkip()
		
	EndDo
	
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRUSAT04B  บAutor  ณMicrosiga           บ Data ณ  08/18/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRelatorio Caixa Resumo                                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function RUSAT04B()

Private _vTotEnt, _vTotSai
Private _lGrupo, _lConta, _lSub
Private _vEnt, _vSaida
Private _cBanco, _nSDant, _cTipo

_vTotEnt := 0
_vTotSai := 0

// Verifica intervalo desejado
If ! RUSAT04BA()
	Return
EndIf


// Verifica parametros informados
_lGrupo := Iif( Mv_par02 == 1, .t., .f. )
_lConta := Iif( Mv_par02 == 2, .t., .f. )
_lSub   := Iif( Mv_par02 == 3, .t., .f. )


// Formata estrutura do arquivo de acordo com parametros informados
_aStru := {}
// Monta browse de acordo com parametros informados
If (_lGrupo )
	Aadd( _aStru, {"GRUPO"   ,"C",10,0} )
ElseIf (_lConta)
	Aadd( _aStru, {"GRUPO"   ,"C",10,0} )
	Aadd( _aStru, {"CONTA"   ,"C",10,0} )
ElseIf (_lSub)
	Aadd( _aStru, {"GRUPO"   ,"C",10,0} )
	Aadd( _aStru, {"CONTA"   ,"C",10,0} )
	Aadd( _aStru, {"SBCONTA" ,"C",10,0} )
EndIf

Aadd( _aStru, {"ENTRADA" ,"N",12,2} )
Aadd( _aStru, {"SAIDA  " ,"N",12,2} )
Aadd( _aStru, {"SALDO"   ,"N",12,2} )
Aadd( _aStru, {"TIPOMOV" ,"C",01,0} )

//Cria arquivo temporario com os campos acima
_Tmp1 := CriaTrab(_aStru,.t.)

If ! Empty(_Tmp1)
	DbUseArea(.t.,__LocalDriver,_Tmp1,"TRB1",.t.,.f.)
EndIf

//Matriz com o nome dos campos do arquivo temporario a serem mostrados no Browse
_aCpo1 := {}

// Se Contas informadas
If (_lGrupo)
	Aadd( _aCpo1, {"GRUPO"   ,"Grupo"    ,"@!" } )
ElseIf (_lConta)
	Aadd( _aCpo1, {"GRUPO"   ,"Grupo"    ,"@!" } )
	Aadd( _aCpo1, {"CONTA"   ,"Conta"    ,"@!" } )
ElseIf (_lSub)
	Aadd( _aCpo1, {"GRUPO"   ,"Grupo"    ,"@!" } )
	Aadd( _aCpo1, {"CONTA"   ,"Conta"    ,"@!" } )
	Aadd( _aCpo1, {"SBCONTA" ,"Sub Conta","@!" } )
EndIf

Aadd( _aCpo1, {"ENTRADA","Entradas"  ,"@E 999,999,999.99" } )
Aadd( _aCpo1, {"SAIDA"  ,"Saidas"    ,"@E 999,999,999.99" } )
Aadd( _aCpo1, {"SALDO"  ,"Saldo"     ,"@E 999,999,999.99" } )
Aadd( _aCpo1, {"TIPOMOV","Tipo Mov"  ,"@!"} )

// Processamento dos registros
RUSAT04BC()

//pega informacao do parametro referente ao banco do CAIXA
_cBanco := GetMv("RST_BCO")
_cBanco := iif(len(_cBanco)==1,_cBanco+"  ",iif(len(_cBanco)==2,_cBanco+" ",_cBanco))
_cAgen  := Space(05)
_cCta   := Space(10)
DbSelectArea("SA6")
DbSetOrder(1)
If DbSeek(xFilial("SA6")+_cBanco)
	_cAgen  := SA6->A6_AGENCIA
	_cCta   := SA6->A6_NUMCON
EndIf

//Variavel para Saldo do Dia Anterior
_nSDant := 0

DbSelectArea("SE8")
DbSetOrder(1)
_dRef := (mv_par01 - 1)
If DbSeek(xFilial("SE8")+_cBanco+_cAgen+_cCta+Dtos(_dRef))
	_nSDant := SE8->E8_SALATUA
Else
	DbGotop()
	DbSeek(xFilial("SE8")+_cBanco+_cAgen+_cCta,.t.)
	Do While !Eof()
		If ALLTRIM(SE8->E8_BANCO)+ALLTRIM(SE8->E8_AGENCIA)+ALLTRIM(SE8->E8_CONTA) == ALLTRIM(_cBanco)+ALLTRIM(_cAgen)+ALLTRIM(_cCta);
			.and. Dtos(SE8->E8_DTSALAT) < Dtos(_dRef)
			_nSDant := SE8->E8_SALATUA
		EndIf
		DbSkip()
	EndDo
EndIf

//Montagem de Browse para interface com o usuario
@ 074,009 To 500,800 Dialog oRUSAT04B Title OemToAnsi("Refer๊ncia "+Dtoc(Mv_par01))
@ 020,002 To 195,395
//@ 002,315 BmpButton Type 6 Action RUSAT04BB()
//@ 002,350 BmpButton Type 1 Action Close(oRUSAT04B)
@ 002,315 BmpButton Type 6 Action (RUSAT04BB(),Close(oRUSAT04B))
@ 024,004 To 190,388 Browse "TRB1" Fields _aCpo1
// Totais
@ 200,010 Say OemToAnsi("Saldo Anterior")
@ 200,050 Say _nSDant Picture "@E 999,999,999.99" Size 080,14
@ 200,110 Say OemToAnsi("Entradas")
@ 200,150 Say _vTotEnt  Picture "@E 999,999,999.99" Size 080,14
@ 200,220 Say OemToAnsi("Saํdas")
@ 200,260 Say _vTotSai  Picture "@E 999,999,999.99" Size 080,14
@ 200,320 Say OemToAnsi("Saldo Atual")
@ 200,360 Say _nSDant + (_vTotEnt-_vTotSai) Picture "@E 999,999,999.99" Size 080,14
Activate Dialog oRUSAT04B Centered

DbSelectArea("TRB1")
DbCloseArea()
Ferase(_Tmp1+".DBF")

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRUSAT04   บAutor  ณMicrosiga           บ Data ณ  09/04/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RUSAT04BC()

Local _lGrupo, _lConta, _lSub, _cTipo

_vTotEnt := 0
_vTotSai := 0

// Verifica parametros informados
_lGrupo := Iif( Mv_par02 == 1, .t., .f. )
_lConta := Iif( Mv_par02 == 2, .t., .f. )
_lSub   := Iif( Mv_par02 == 3, .t., .f. )

DbSelectArea("SZD")
DbSetOrder(1)
DbGoTop()

_cGrpAnt := SZD->ZD_GRUPO
_cCtaAnt := SZD->ZD_CONTA
_cSubAnt := SZD->ZD_SBCONTA
_vEnt    := 0
_vSaida  := 0
_vSaldo  := 0
_vTotEnt := 0
_vTotSai := 0
_cTipo   := "" //Tipo de Movimentacao (T=Transf, ""=Entrada e Saida)

Do While !eof()
	
	If !(Dtos(SZD->ZD_DATA) == Dtos(Mv_par01))
		DbSelectArea("SZD")
		DbSkip()
		Loop
	EndIF
	
	If (_lGrupo )
		If SZD->ZD_GRUPO == _cGrpAnt
			_cGrpAnt := SZD->ZD_GRUPO
			_vEnt    := _vEnt + (iif(SZD->ZD_TIPOMOV == "E",SZD->ZD_VALOR,0))
			_vSaida  := _vSaida + (iif(SZD->ZD_TIPOMOV == "S",SZD->ZD_VALOR,0))
		Else
			If !(_vEnt == 0 .and. _vSaida == 0)
				_fGrava()
			EndIf
			_vTotEnt := _vTotEnt + _vEnt
			_vTotSai := _vTotSai + _vSaida
			_cGrpAnt := SZD->ZD_GRUPO
			_vEnt    := 0
			_vSaida  := 0
			_vEnt    := _vEnt + (iif(SZD->ZD_TIPOMOV == "E",SZD->ZD_VALOR,0))
			_vSaida  := _vSaida + (iif(SZD->ZD_TIPOMOV == "S",SZD->ZD_VALOR,0))
		EndIf
	ElseIf (_lConta)
		If SZD->ZD_GRUPO == _cGrpAnt .and. SZD->ZD_CONTA == _cCtaAnt
			_cGrpAnt := SZD->ZD_GRUPO
			_cCtaAnt := SZD->ZD_CONTA
			_vEnt    := _vEnt + (iif(SZD->ZD_TIPOMOV == "E",SZD->ZD_VALOR,0))
			_vSaida  := _vSaida + (iif(SZD->ZD_TIPOMOV == "S",SZD->ZD_VALOR,0))
		Else
			If !(_vEnt == 0 .and. _vSaida == 0)
				_fGrava()
			EndIf
			_vTotEnt := _vTotEnt + _vEnt
			_vTotSai := _vTotSai + _vSaida
			_cGrpAnt := SZD->ZD_GRUPO
			_cCtaAnt := SZD->ZD_CONTA
			_vEnt    := 0
			_vSaida  := 0
			_vEnt    := _vEnt + (iif(SZD->ZD_TIPOMOV == "E",SZD->ZD_VALOR,0))
			_vSaida  := _vSaida + (iif(SZD->ZD_TIPOMOV == "S",SZD->ZD_VALOR,0))
		EndIf
	ElseIf (_lSub)
		If SZD->ZD_GRUPO == _cGrpAnt .and. SZD->ZD_CONTA == _cCtaAnt .and. SZD->ZD_SBCONTA == _cSubAnt
			_cGrpAnt := SZD->ZD_GRUPO
			_cCtaAnt := SZD->ZD_CONTA
			_cSubAnt := SZD->ZD_SBCONTA
			_vEnt    := _vEnt + (iif(SZD->ZD_TIPOMOV == "E",SZD->ZD_VALOR,0))
			_vSaida  := _vSaida + (iif(SZD->ZD_TIPOMOV == "S",SZD->ZD_VALOR,0))
		Else
			If !(_vEnt == 0 .and. _vSaida == 0)
				_fGrava()
			EndIf
			_vTotEnt := _vTotEnt + _vEnt
			_vTotSai := _vTotSai + _vSaida
			_cGrpAnt := SZD->ZD_GRUPO
			_cCtaAnt := SZD->ZD_CONTA
			_cSubAnt := SZD->ZD_SBCONTA
			_vEnt    := 0
			_vSaida  := 0
			_vEnt    := _vEnt + (iif(SZD->ZD_TIPOMOV == "E",SZD->ZD_VALOR,0))
			_vSaida  := _vSaida + (iif(SZD->ZD_TIPOMOV == "S",SZD->ZD_VALOR,0))
		EndIf
		
	EndIf
	
	DbSelectArea("SZD")
	DbSkip()
	
EndDo

If !Empty(SZD->ZD_GRP_DES)
	_cTipo := "T"
EndIf

If !(_vEnt == 0 .and. _vSaida == 0)
	_fGrava()
EndIf

_vTotEnt := _vTotEnt + _vEnt
_vTotSai := _vTotSai + _vSaida

//
DbSelectArea("TRB1")
DBGoTop()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRUSAT04   บAutor  ณMicrosiga           บ Data ณ  09/04/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function _fGrava()

Local _lGrupo, _lConta, _lSub

// Verifica parametros informados
_lGrupo := Iif( Mv_par02 == 1, .t., .f. )
_lConta := Iif( Mv_par02 == 2, .t., .f. )
_lSub   := Iif( Mv_par02 == 3, .t., .f. )

If (_lGrupo )
	DbSelectArea("TRB1")
	If RecLock("TRB1",.t.)
		TRB1->GRUPO   := _cGrpAnt
		MsUnLock()
	EndIF
ElseIf (_lConta)
	DbSelectArea("TRB1")
	If RecLock("TRB1",.t.)
		TRB1->GRUPO   := _cGrpAnt
		TRB1->CONTA   := _cCtaAnt
		MsUnLock()
	EndIF
ElseIf (_lSub)
	DbSelectArea("TRB1")
	If RecLock("TRB1",.t.)
		TRB1->GRUPO   := _cGrpAnt
		TRB1->CONTA   := _cCtaAnt
		TRB1->SBCONTA := _cSubAnt
		MsUnLock()
	EndIF
EndIf

DbSelectArea("TRB1")
If RecLock("TRB1",.f.)
	TRB1->ENTRADA := _vEnt
	TRB1->SAIDA   := _vSaida
	TRB1->SALDO   := _vEnt - _vSaida
	TRB1->TIPOMOV := _cTipo
	MsUnLock()
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRUSAT04   บAutor  ณMicrosiga           บ Data ณ  09/04/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RUSAT04BB()

// Declara variaveis
Local  oFont14, oFont14N, oFont14S, oPrn
Local  nLin, nX , _nTotal
Local  lBold, lUnderL, lPixel, lPrint
Local _lGrupo, _lConta, _lSub
Local _TotEnt, _TotSai
Local _cGRPant, _cCTAant, _cSBCant, _nSaldo

_lGrupo := Iif( Mv_par02 == 1, .t., .f. )
_lConta := Iif( Mv_par02 == 2, .t., .f. )
_lSub   := Iif( Mv_par02 == 3, .t., .f. )
_TotEnt := 0
_TotSai := 0
_nTotal := 0

// Seleciona arquivo temporario
DbSelectArea("TRB1")
DBGoTop()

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
oPrn   := TMSPrinter():New("Resumo de Fechamento do Caixa")
// Define formato da pagina - LandScape / Portrait
oPrn:SetPortrait()

DbSelectArea("SZD")
DbSetOrder(1)
DbGoTop()

Do While !eof()
	
	If !(Dtos(SZD->ZD_DATA) == Dtos(Mv_par01))
		DbSkip()
		Loop
	EndIF
	
	If !Empty(SZD->ZD_GRP_DES)
		DbSkip()
		Loop
	EndIF
	
	_TotEnt := _TotEnt + (iif(SZD->ZD_TIPOMOV == "E",SZD->ZD_VALOR,0))
	_TotSai := _TotSai + (iif(SZD->ZD_TIPOMOV == "S",SZD->ZD_VALOR,0))
	
	DbSkip()
	
EndDo

DbSelectarea("TRB1")
DbGotop()

If RecCount() < 1
	MsgBox("Nao ha relatorio para exibir!","A T E N C A O","ALERT")
	Return
Endif

oPrn:EndPage()
oPrn:StartPage()
nLin:= 0
nX  := 0

nLin += 50

If SM0->M0_CODIGO == "01"
   cBitMap := "rust.bmp"
ElseIf SM0->M0_CODIGO == "02"
   cBitMap := "resinar.bmp"
Else
   cBitMap := ""
EndIf
oPrn:Box(150,050,350,3200)
oPrn:SayBitMap(175,060,cBitMap,200,150)
oPrn:Say(0175,0800,OemToAnsi("Resumo de Fechamento do Caixa"),oFont14N,50)
oPrn:Say(0250,0800,OemToAnsi("Data Refer๊ncia"),oFont14N,50)
oPrn:Say(0250,1400,Transform(mv_par01,"99/99/9999"),oFont14N,50)
oPrn:Say(0370,0250,OemToAnsi("Saldo do dia Anterior"),oFont14N,50)
oPrn:Say(0370,1650,Transform(_nSDant,"@E 99,999,999,999.99" ),oFont14N,50)
oPrn:Say(0565,0250,OemToAnsi("ENTRADAS"),oFont14N,50)
oPrn:Say(0565,1650,Transform(_TotEnt,"@E 99,999,999,999.99" ),oFont14N,50)
oPrn:Say(0760,0250,OemToAnsi("Sub Total (Saldo dia Anterior + Entradas)"),oFont14N,50)
oPrn:Say(0765,1650,Transform(_nSDant + _TotEnt,"@E 99,999,999,999.99" ),oFont14N,50)
oPrn:Say(0960,0250,OemToAnsi("SAIDAS"),oFont14N,50)
oPrn:Say(0960,1650,Transform(_TotSai,"@E 99,999,999,999.99" ),oFont14N,50)
oPrn:Say(1150,0250,OemToAnsi("Saldo Final (Sub-Total - Saํdas)"),oFont14N,50)
oPrn:Say(1150,1650,Transform(_nSDant + (_TotEnt - _TotSai),"@E 99,999,999,999.99" ),oFont14N,50)

oPrn:Line(1345,050,1345,3200)
oPrn:Say(1440,0250,OemToAnsi("Resumo:"),oFont14N,50)
If (_lGrupo)
	oPrn:Say(1500,0250,OemToAnsi("Grupo:"),oFont14N,50)
ElseIf (_lConta)
	oPrn:Say(1500,0250,OemToAnsi("Conta:"),oFont14N,50)
ElseIf (_lSub)
	oPrn:Say(1500,0250,OemToAnsi("SbConta:"),oFont14N,50)
EndIf

oPrn:Say(1500,1650,OemToAnsi("Saldo:"),oFont14N,50)


nLin := 1635

While !Eof()
	
	If nLin > 2935
		
		oPrn:EndPage()
		oPrn:StartPage()
		nLin := 0
		nLin := 370
		nX   := 0
      If SM0->M0_CODIGO == "01"
         cBitMap := "rust.bmp"
      ElseIf SM0->M0_CODIGO == "02"
         cBitMap := "resinar.bmp"
      Else
         cBitMap := ""
      EndIf
		oPrn:Box(150,050,350,3200)
		oPrn:SayBitmap(175,060,cBitMap,200,150)
		oPrn:Say(0175,0800,OemToAnsi("Resumo de Fechamento do Caixa"),oFont14N,50)
		oPrn:Say(0250,0800,OemToAnsi("Data Refer๊ncia"),oFont14N,50)
		oPrn:Say(0250,1400,Transform(mv_par01,"99/99/9999"),oFont14N,50)
		oPrn:Say(nLin,0250,OemToAnsi("Resumo:"),oFont14N,50)
		nLin ++
		If (_lGrupo)
			oPrn:Say(1500,0250,OemToAnsi("Grupo:"),oFont14N,50)
		ElseIf (_lConta)
			oPrn:Say(1500,0250,OemToAnsi("Conta:"),oFont14N,50)
		ElseIf (_lSub)
			oPrn:Say(1500,0250,OemToAnsi("SbConta:"),oFont14N,50)
		EndIf
		oPrn:Say(nLin,1650,OemToAnsi("Saldo:") ,oFont14N,50)
		nLin ++
	Endif
	
	DbSelectArea("TRB1")
	DbSkip()
	
EndDo

totSaldo := 0

DbSelectArea("SZE")
DbSetOrder(2)
DbGotop()

Do While !Eof()
	
	_cGRPant := SZE->ZE_GRUPO
	_cCTAant := SZE->ZE_CONTA
	_cSBCant := SZE->ZE_SBCONTA
        _nSaldo  := 0
	totsaldo := 0
	If (_lGrupo)
	ElseIf (_lConta)
	ElseIf (_lSub)
	EndIf
	
	Do While iif((_lGrupo),_cGRPant == SZE->ZE_GRUPO,iif((_lConta),_cCTAant == SZE->ZE_CONTA, _cSBCant == SZE->ZE_SBCONTA))
		
		If (_lGrupo)
			_cCTAant := SZE->ZE_CONTA
			_cSBCant := SZE->ZE_SBCONTA
		ElseIf (_lConta)
			_cGRPant := SZE->ZE_GRUPO
			_cSBCant := SZE->ZE_SBCONTA
		ElseIf (_lSub)
			_cGRPant := SZE->ZE_GRUPO
			_cCTAant := SZE->ZE_CONTA
		EndIf
		_nsaldo  := 0
		Do While _cGRPant == SZE->ZE_GRUPO .and. _cCTAant == SZE->ZE_CONTA .and.;
			_cSBCant == SZE->ZE_SBCONTA
			If SZE->ZE_DATA > mv_par01
				DbSkip()
				Exit
			EndIF
			_nSaldo := SZE->ZE_SALATU
			DbSkip()
		EndDo
		totSaldo := totSaldo + _nSaldo
	EndDo
	
	If !(totsaldo == 0)
		If (_lGrupo)
			DbSelectArea("SZA")
			DbSetOrder(1)
			DbSeek(xFilial("SZA")+_cGRPant)
			_cDesc1 := SZA->ZA_DESCRI
			oPrn:Say(nLin,0100,SZA->ZA_GRUPO,oFont14,50)
			oPrn:Say(nLin,0300,_cDesc1,oFont14,50)
			oPrn:Say(nLin,1650,Transform(totsaldo,"@E 99,999,999,999.99" ),oFont14,50)
		ElseIf (_lConta)
			DbSelectArea("SZB")
			DbSetOrder(1)
			DbSeek(xFilial("SZB")+_cCTAant)
			_cDesc2 := SZB->ZB_DESCRI
			oPrn:Say(nLin,0100,SZB->ZB_CONTA,oFont14,50)
			oPrn:Say(nLin,0300,_cDesc2,oFont14,50)
			oPrn:Say(nLin,1650,Transform(totsaldo,"@E 99,999,999,999.99" ),oFont14,50)
		ElseIf (_lSub)
			DbSelectArea("SZC")
			DbSetOrder(1)
			DbSeek(xFilial("SZC")+_cSBCant)
			_cDesc3 := SZC->ZC_DESCRI
			oPrn:Say(nLin,0100,SZC->ZC_SBCONTA,oFont14,50)
			oPrn:Say(nLin,0300,_cDesc3,oFont14,50)
			oPrn:Say(nLin,1650,Transform(totsaldo,"@E 99,999,999,999.99" ),oFont14,50)
		EndIf
		
		nLin += 050
		
	EndIf
	
	DbSelectArea("SZE")
	_nTotal  := _nTotal + totsaldo
	
EndDo

nLin += 100
oPrn:Line(nLin,050,nLin,3200)
nLin += 050
oPrn:Say(nLin,0250,"Total",oFont14N,50)
oPrn:Say(nLin,1550,Transform(_nTotal,"@E 99,999,999,999.99" ),oFont14N,50)
nLin += 050
oPrn:Line(nLin,050,nLin,3200)

//oPrn:Line(nLin,050,nLin,3200)
//oPrn:Box(200, 050,350,3200)

// Exibe spool de impressao
oPrn:Preview()

DbSelectArea("TRB1")
DbGotop()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRUSAT04C  บAutor  ณMicrosiga           บ Data ณ  08/17/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEssa rotina tem o objetivo de exibir os movimentos de       บฑฑ
ฑฑบ          ณacordo com os parametros informados em forma de extrato.    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function RUSAT04C()

Private _vTotEnt, _vTotSai, _vEntant, _vSaiant
Private _lGrupo, _lConta, _lSub, _nSDant
Private _cMsg, _nTGeral

// Verifica intervalo desejado
If ! RUSAT04E()
	Return
EndIf

// Verifica parametros informados
_lGrupo := Iif( ! Empty(Mv_par01) .and. ! Empty(Mv_par02),.t.,.f.)
_lConta := Iif( ! Empty(Mv_par03) .and. ! Empty(Mv_par04),.t.,.f.)
_lSub   := Iif( ! Empty(Mv_par05) .and. ! Empty(Mv_par06),.t.,.f.)

_nTGeral := 0
_vTotEnt := 0
_vTotSai := 0
_vEntant := 0
_vSaiant := 0
// Variavel para Saldo do Dia Anterior
_nSDant := 0

//e/ Consistencia dos parametros informados
If ! (_lGrupo) .and. (_lConta .and. _lSub) .or.;
	(_lGrupo) .and. !(_lConta) .and. (_lSub) .or.;
	! (_lGrupo .and. _lConta) .and. (_lSub)
	_cMsg := OemToAnsi("O intervalo informado nใo ้ vแlido."+Chr(13))
	_cMsg += OemToAnsi("Verifique os parametros digitados.")
	Help(" ",1,"RUSAT04C",,_cMsg,4,1)
	Return
EndIf

// Formata estrutura do arquivo de acordo com parametros informados
_aStr1 := {}
// Monta browse de acordo com parametros informados
If (_lGrupo == .T.) .and. (_lConta == .F.) .and. (_lSub == .F.)
	Aadd( _aStr1, {"GRUPO"   ,"C",10,0} )
ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .F.)
	Aadd( _aStr1, {"GRUPO"   ,"C",10,0} )
	Aadd( _aStr1, {"CONTA"   ,"C",10,0} )
ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .T.)
	Aadd( _aStr1, {"GRUPO"   ,"C",10,0} )
	Aadd( _aStr1, {"CONTA"   ,"C",10,0} )
	Aadd( _aStr1, {"SBCONTA" ,"C",10,0} )
EndIf

Aadd( _aStr1, {"DTMOV"   ,"D",08,0} )
Aadd( _aStr1, {"HISTORI" ,"C",60,0} )
Aadd( _aStr1, {"ENTRADA" ,"N",12,2} )
Aadd( _aStr1, {"SAIDA  " ,"N",12,2} )
Aadd( _aStr1, {"SALDO"   ,"N",12,2} )
Aadd( _aStr1, {"TEMMOV"  ,"C",01,0} )// Verifica se Teve Movimentacao

//Cria arquivo temporario com os campos acima
_Tmp1 := CriaTrab(_aStr1,.t.)

If ! Empty(_Tmp1)
	DbUseArea(.t.,__LocalDriver,_Tmp1,"TRB1",.t.,.f.)
EndIf

//Matriz com o nome dos campos do arquivo temporario a serem mostrados no Browse
_aCpo1 := {}

// Se Contas informadas
If (_lGrupo == .T.) .and. (_lConta == .F.) .and. (_lSub == .F.)
	Aadd( _aCpo1, {"GRUPO"   ,"Grupo"    ,"@!" } )
ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .F.)
	Aadd( _aCpo1, {"GRUPO"   ,"Grupo"    ,"@!" } )
	Aadd( _aCpo1, {"CONTA"   ,"Conta"    ,"@!" } )
ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .T.)
	Aadd( _aCpo1, {"GRUPO"   ,"Grupo"    ,"@!" } )
	Aadd( _aCpo1, {"CONTA"   ,"Conta"    ,"@!" } )
	Aadd( _aCpo1, {"SBCONTA" ,"Sub Conta","@!" } )
EndIf

Aadd( _aCpo1, {"DTMOV"  ,"Data"     ,"@D" } )
Aadd( _aCpo1, {"HISTORI","Historico", } )
Aadd( _aCpo1, {"ENTRADA","Entrada"  ,"@E 999,999,999.99" } )
Aadd( _aCpo1, {"SAIDA"  ,"Saida"    ,"@E 999,999,999.99" } )
Aadd( _aCpo1, {"SALDO"  ,"Saldo"    ,"@E 999,999,999.99" } )

_cIndTmp := CriaTrab(Nil,.F.)
If (_lGrupo == .T.) .and. (_lConta == .F.) .and. (_lSub == .F.)
	_cChave := "GRUPO+Dtos(DTMOV)"
ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .F.)
	_cChave := "GRUPO+CONTA+Dtos(DTMOV)"
ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .T.)
	_cChave := "GRUPO+CONTA+SBCONTA+Dtos(DTMOV)"
EndIf

IndRegua("TRB1",_cIndTmp, _cChave,,,"Indice Temporario...")

//Processa Registro Arquivo Temporario
RUSAT04C1()

_cBanco := GetMv("RST_BCO")
_cBanco := iif(len(_cBanco)==1,_cBanco+"  ",iif(len(_cBanco)==2,_cBanco+" ",_cBanco))
_cAgen  := Space(05)
_cCta   := Space(10)
DbSelectArea("SA6")
DbSetOrder(1)
If DbSeek(xFilial("SA6")+_cBanco)
	_cAgen  := SA6->A6_AGENCIA
	_cCta   := SA6->A6_NUMCON
EndIf

DbSelectArea("SE8")
DbSetOrder(1)
_dRef := (mv_par07 - 1)
If DbSeek(xFilial("SE8")+Substr(_cBanco,1,3)+Substr(_cAgen,1,5)+Substr(_cCta,1,10)+Dtos(_dRef))
	_nSDant := SE8->E8_SALATUA
Else
	DbGotop()
	DbSeek(xFilial("SE8")+Substr(_cBanco,1,3)+Substr(_cAgen,1,5)+Substr(_cCta,1,10),.t.)
	Do While !Eof()
		If ALLTRIM(SE8->E8_BANCO)+ALLTRIM(SE8->E8_AGENCIA)+ALLTRIM(SE8->E8_CONTA) == ALLTRIM(_cBanco)+ALLTRIM(_cAgen)+ALLTRIM(_cCta);
			.and. Dtos(SE8->E8_DTSALAT) < Dtos(_dRef)
			_nSDant := SE8->E8_SALATUA
		EndIf
		DbSkip()
	EndDo
EndIf

DbSelectArea("TRB1")
DbSetOrder(1)
DbGoTop()
//Montagem de Browse para interface com o usuario
@ 074,009 To 500,800 Dialog oRUSAT04 Title OemToAnsi("De "+Dtoc(Mv_par07)+" at้ "+Dtoc(Mv_par08))
@ 020,002 To 195,395
//@ 002,315 BmpButton Type 6 Action RUSAT04C2()
//@ 002,350 BmpButton Type 1 Action Close(oRUSAT04)
@ 002,315 BmpButton Type 6 Action (RUSAT04C2(),Close(oRUSAT04))
@ 024,004 To 190,388 Browse "TRB1" Fields _aCpo1
// Totais
@ 200,010 Say OemToAnsi("Saldo Anterior")
@ 200,050 Say _nSDant Picture "@E 999,999,999.99" Size 080,14
@ 200,110 Say OemToAnsi("Entradas")
@ 200,150 Say _vTotEnt Picture "@E 999,999,999.99" Size 080,14
@ 200,220 Say OemToAnsi("Saํdas")
@ 200,260 Say _vTotSai Picture "@E 999,999,999.99" Size 080,14
@ 200,320 Say OemToAnsi("Saldo Atual")
@ 200,360 Say _nSDant + (_vTotEnt - _vTotSai) Picture "@E 999,999,999.99" Size 080,14
Activate Dialog oRUSAT04 Centered

DbSelectArea("TRB1")
DbCloseArea()
Ferase(_Tmp1+".DBF")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRUSAT04   บAutor  ณMicrosiga           บ Data ณ  09/06/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function RUSAT04C2()

// Declara variaveis
Local  oFont14, oFont14N, oFont14S, oPrn
Local  nLin, nX , nTotal
Local  lBold, lUnderL, lPixel, lPrint

// Seleciona arquivo temporario
DbSelectArea("TRB1")
DBGoTop()

lBold     := .t.
lUnderL   := .t.
lPixel    := .t.
lPrint    := .f.
_nEntrada := 0
_nSaida   := 0

// Define fontes
oFont08  := TFont():New("Times New Roman",,08,,.f.,,,,,.f.)
oFont09  := TFont():New("Times New Roman",,09,,.f.,,,,,.f.)
oFont09N := TFont():New("Times New Roman",,09,,.t.,,,,,.f.)
oFont10  := TFont():New("Times New Roman",,10,,.f.,,,,,.f.)
oFont14  := TFont():New("Times New Roman",,14,,.f.,,,,,.f.)
oFont14N := TFont():New("Times New Roman",,14,,.t.,,,,,.f.)
oFont14S := TFont():New("Times New Roman",,14,,.f.,,,,,.t.)

// Instancia objeto
oPrn   := TMSPrinter():New("Extrato Caixa")
// Define formato da pagina - LandScape / Portrait
oPrn:SetPortrait()

DbSelectarea("TRB1")
DbGotop()

If RecCount() < 1
	MsgBox("Nao ha relatorio para exibir!","A T E N C A O","ALERT")
	Return
Endif

oPrn   :EndPage()
oPrn   :StartPage()
nLin   := 0
nX     := 0
_nPag  := 1
_lPrim := .T.

nLin += 50

If SM0->M0_CODIGO == "01"
   cBitMap := "rust.bmp"
ElseIf SM0->M0_CODIGO == "02"
   cBitMap := "resinar.bmp"
Else
   cBitMap := ""
EndIf
oPrn:Box(0150,0050,0350,2300)
//oPrn:SayBitmap(0060,060,cBitMap,200,150)
oPrn:Say(0175,1000,OemToAnsi("EXTRATO CAIXA"),oFont10,50)
oPrn:Say(0250,0800,OemToAnsi("DE"),oFont10,50)
oPrn:Say(0250,0900,Transform(mv_par07,"99/99/9999"),oFont10,50)
oPrn:Say(0250,1100,OemToAnsi("ATษ"),oFont10,50)
oPrn:Say(0250,1300,Transform(mv_par08,"99/99/9999"),oFont10,50)
oPrn:Say(0250,2100,Transform(_nPag,"@E 9999"),oFont09,50)
oPrn:Say(0370,0100,OemToAnsi("Data"),oFont09,50)
oPrn:Say(0370,0350,OemToAnsi("Hist๓rico"),oFont09,50)
oPrn:Say(0370,1700,OemToAnsi("Entrada"),oFont09,50)
oPrn:Say(0370,1900,OemToAnsi("Saํda"),oFont09,50)
oPrn:Say(0370,2100,OemToAnsi("Saldo"),oFont09,50)
nLin := 0450

While !Eof()
	
	If nLin > 2800

		_nPag := _nPag + 1
		oPrn:EndPage()
		oPrn:StartPage()
		nLin := 0
		nX   := 0
      If SM0->M0_CODIGO == "01"
         cBitMap := "rust.bmp"
      ElseIf SM0->M0_CODIGO == "02"
         cBitMap := "resinar.bmp"
      Else
         cBitMap := ""
      EndIf
      oPrn:Box(0150,0050,0350,2300)
      //oPrn:SayBitmap(0060,060,cBitMap,200,150)
      oPrn:Say(0175,1000,OemToAnsi("EXTRATO CAIXA"),oFont10,50)
      oPrn:Say(0250,0800,OemToAnsi("DE"),oFont10,50)
      oPrn:Say(0250,0900,Transform(mv_par07,"99/99/9999"),oFont10,50)
      oPrn:Say(0250,1100,OemToAnsi("ATษ"),oFont10,50)
      oPrn:Say(0250,1300,Transform(mv_par08,"99/99/9999"),oFont10,50)
      oPrn:Say(0250,2100,Transform(_nPag,"@E 9999"),oFont09,50)
      oPrn:Say(0370,0100,OemToAnsi("Data"),oFont09,50)
      oPrn:Say(0370,0350,OemToAnsi("Hist๓rico"),oFont09,50)
      oPrn:Say(0370,1700,OemToAnsi("Entrada"),oFont09,50)
      oPrn:Say(0370,1900,OemToAnsi("Saํda"),oFont09,50)
      oPrn:Say(0370,2100,OemToAnsi("Saldo"),oFont09,50)
      nLin := 0450
	  If (_lGrupo == .T.) .and. (_lConta == .F.) .and. (_lSub == .F.)
	     DbSelectArea("SZA")
		 DbSetOrder(1)
		 DbSeek(xFilial("SZA")+TRB1->GRUPO)
		 _cDesc1 := SZA->ZA_DESCRI
		 oPrn:Say(nLin,0100,"Grupo:",oFont08,50)
		 oPrn:Say(nLin,0250,_cDesc1,oFont08,50)
		 nLin += 50
	  ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .F.)
	     DbSelectArea("SZA")
		 DbSetOrder(1)
		 DbSeek(xFilial("SZA")+TRB1->GRUPO)
		 _cDesc1 := SZA->ZA_DESCRI
		 oPrn:Say(nLin,0100,"Grupo:",oFont08,50)
		 oPrn:Say(nLin,0250,_cDesc1,oFont08,50)
		 nLin += 50
		 DbSelectArea("SZB")
		 DbSetOrder(1)
		 DbSeek(xFilial("SZB")+TRB1->CONTA)
		 _cDesc2 := SZB->ZB_DESCRI
		 oPrn:Say(nLin,0100,"Conta:",oFont08,50)
		 oPrn:Say(nLin,0250,_cDesc2,oFont08,50)
		 nLin += 50
	  ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .T.)
		 DbSelectArea("SZA")
		 DbSetOrder(1)
		 DbSeek(xFilial("SZA")+TRB1->GRUPO)
		 _cDesc1 := SZA->ZA_DESCRI
		 oPrn:Say(nLin,0100,"Grupo:",oFont08,50)
		 oPrn:Say(nLin,0250,_cDesc1,oFont08,50)
		 nLin += 50
		 DbSelectArea("SZB")
		 DbSetOrder(1)
		 DbSeek(xFilial("SZB")+TRB1->CONTA)
		 _cDesc2 := SZB->ZB_DESCRI
		 oPrn:Say(nLin,0100,"Conta:",oFont08,50)
		 oPrn:Say(nLin,0250,_cDesc2,oFont08,50)
		 nLin += 50
		 DbSelectArea("SZC")
		 DbSetOrder(1)
		 DbSeek(xFilial("SZC")+TRB1->SBCONTA)
		 _cDesc3 := SZC->ZC_DESCRI
		 oPrn:Say(nLin,0100,"Sub-Conta:",oFont08,50)
		 oPrn:Say(nLin,0250,_cDesc3,oFont08,50)
		 nLin += 50
	  EndIf
	Endif
	
	If Substr(TRB1->HISTORI,1,5)$"*****"
	
		If !(_nEntrada == 0 .and. _nSaida == 0)
            If (_lGrupo == .T.) .and. (_lConta == .F.) .and. (_lSub == .F.)
			    oPrn:Say(nLin,0100,"Total - "+_cDesc1,oFont08,50)
			ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .F.)
			    oPrn:Say(nLin,0100,"Total - "+_cDesc1+"-"+_cDesc2,oFont08,50)
			ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .T.)
			    oPrn:Say(nLin,0100,"Total - "+alltrim(_cDesc1)+" - "+alltrim(_cDesc2)+ " - "+alltrim(_cDesc3),oFont08,50)
			EndIf    
			oPrn:Say(nLin,1700,Transform(_nEntrada  ,"@E 999,999,999.99"),oFont09N,50)
			oPrn:Say(nLin,1950,Transform(_nSaida    ,"@E 999,999,999.99"),oFont09N,50)
			nLin += 50
		EndIf
		_nEntrada := 0
		_nSaida   := 0
		oPrn:Line(nLin,0050,nLin,2300)
		nLin += 50
		If (_lGrupo == .T.) .and. (_lConta == .F.) .and. (_lSub == .F.)
			DbSelectArea("SZA")
			DbSetOrder(1)
			DbSeek(xFilial("SZA")+TRB1->GRUPO)
			_cDesc1 := SZA->ZA_DESCRI
			oPrn:Say(nLin,0100,"Grupo:",oFont08,50)
			oPrn:Say(nLin,0250,_cDesc1,oFont08,50)
			nLin += 50
		ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .F.)
			DbSelectArea("SZA")
			DbSetOrder(1)
			DbSeek(xFilial("SZA")+TRB1->GRUPO)
			_cDesc1 := SZA->ZA_DESCRI
			oPrn:Say(nLin,0100,"Grupo:",oFont08,50)
			oPrn:Say(nLin,0250,_cDesc1,oFont08,50)
			nLin += 50
			DbSelectArea("SZB")
			DbSetOrder(1)
			DbSeek(xFilial("SZB")+TRB1->CONTA)
			_cDesc2 := SZB->ZB_DESCRI
			oPrn:Say(nLin,0100,"Conta:",oFont08,50)
			oPrn:Say(nLin,0250,_cDesc2,oFont08,50)
			nLin += 50
		ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .T.)
			DbSelectArea("SZA")
			DbSetOrder(1)
			DbSeek(xFilial("SZA")+TRB1->GRUPO)
			_cDesc1 := SZA->ZA_DESCRI
			oPrn:Say(nLin,0100,"Grupo:",oFont08,50)
			oPrn:Say(nLin,0250,_cDesc1,oFont08,50)
			nLin += 50
			DbSelectArea("SZB")
			DbSetOrder(1)
			DbSeek(xFilial("SZB")+TRB1->CONTA)
			_cDesc2 := SZB->ZB_DESCRI
			oPrn:Say(nLin,0100,"Conta:",oFont08,50)
			oPrn:Say(nLin,0250,_cDesc2,oFont08,50)
			nLin += 50
			DbSelectArea("SZC")
			DbSetOrder(1)
			DbSeek(xFilial("SZC")+TRB1->SBCONTA)
			_cDesc3 := SZC->ZC_DESCRI
			oPrn:Say(nLin,0100,"Sub-Conta:",oFont08,50)
			oPrn:Say(nLin,0250,_cDesc3,oFont08,50)
			nLin += 50
		EndIf
		nLin += 50
	EndIf
	
	_nEntrada := _nEntrada + TRB1->ENTRADA
	_nSaida   := _nSaida   + TRB1->SAIDA
	
	oPrn:Say(nLin,0100,Transform(TRB1->DTMOV  ,"99/99/9999"),oFont08,50)
	oPrn:Say(nLin,0350,TRB1->HISTORI,oFont08,50)
	oPrn:Say(nLin,1700,Transform(TRB1->ENTRADA,"@Z@E 999,999.99"),oFont08,50)
	oPrn:Say(nLin,1900,Transform(TRB1->SAIDA  ,"@Z@E 999,999.99"),oFont08,50)
	_vEntant := 0
	_vSaiant := 0
	_vEntant := TRB1->ENTRADA
	_vSaiant := TRB1->SAIDA
	_nSDant  := _nSDant + (_vEntant - _vSaiant)
	oPrn:Say(nLin,2100,Transform(TRB1->SALDO ,"@E 9,999,999.99"),oFont08,50)
	
	DbSelectArea("TRB1")
	DbSkip()
	nLin += 50
	
EndDo

If !(_nEntrada == 0 .and. _nSaida == 0)
    If (_lGrupo == .T.) .and. (_lConta == .F.) .and. (_lSub == .F.)
       oPrn:Say(nLin,0100,"Total - "+_cDesc1,oFont09N,50)
    ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .F.)
       oPrn:Say(nLin,0100,"Total - "+_cDesc1+"-"+_cDesc2,oFont09N,50)
    ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .T.)
       oPrn:Say(nLin,0100,"Total - "+alltrim(_cDesc1)+" - "+alltrim(_cDesc2)+" - "+ alltrim(_cDesc3),oFont09N,50)
    EndIf    
	oPrn:Say(nLin,1700,Transform(_nEntrada  ,"@E 999,999,999.99"),oFont09N,50)
	oPrn:Say(nLin,1950,Transform(_nSaida    ,"@E 999,999,999.99"),oFont09N,50)
EndIf
oPrn:Line(3000,0050,3000,2300)
oPrn:Say(3000,0100,OemToAnsi("Total Geral"),oFont09N,50)
//@Z - Nao imprime o campo quando o valor e 0(zero)
oPrn:Say(3000,1650,Transform(_vTotEnt,"@E 9,999,999.99"),oFont09N,50)
oPrn:Say(3000,1850,Transform(_vTotSai,"@E 9,999,999.99"),oFont09N,50)
oPrn:Say(3000,2050,Transform(_nTGeral,"@E 9,999,999.99"),oFont09N,50)

// Exibe spool de impressao
oPrn:Preview()

DbSelectArea("TRB1")
DbGotop()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRUSAT04   บAutor  ณMicrosiga           บ Data ณ  09/06/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RUSAT04C1()

Private _nSalant, _aSaldo
Private _lFirst , _nTotGrp

DbSelectArea("SZD")
If (_lGrupo == .T.) .and. (_lConta == .F.) .and. (_lSub == .F.)
	//FILIAL + GRUPO + DTOS(DATA)
	DbSetOrder(3)
ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .F.)
	//FILIAL + GRUPO + CONTA + DTOS(DATA)
	DbSetOrder(4)
ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .T.)
	//FILIAL + GRUPO + CONTA + SUBCONTA + DTOS(DATA)
	DbSetOrder(1)
EndIf

DbGoTop()

_nSalant := 0
_lFirst  := .T.
_lSalant := .F.
_nTotGrp := 0

_cGrpAtu := _cGrpAnt := SZD->ZD_GRUPO
_cCtaAtu := _cCtaAnt := SZD->ZD_CONTA
_cSubAtu := _cSubAnt := SZD->ZD_SBCONTA

Do While !eof()
	
	If !(Dtos(Mv_par07) <= Dtos(SZD->ZD_DATA) .and.  Dtos(SZD->ZD_DATA) <= Dtos(Mv_par08))
		DbSkip()
		Loop
	EndIf
	
	If !(mv_par01 <= SZD->ZD_GRUPO .and. SZD->ZD_GRUPO <= mv_par02)
		DbSkip()
		Loop
	EndIf
	
	If !(mv_par03 <= SZD->ZD_CONTA .and. SZD->ZD_CONTA <= iif(empty(mv_par04),"9999999999",mv_par04))
		DbSkip()
		Loop
	EndIf
	
	If !(mv_par05 <= SZD->ZD_SBCONTA .and. SZD->ZD_SBCONTA <= iif(empty(mv_par06),"9999999999",mv_par06))
		DbSkip()
		Loop
	EndIf
	
	If (_lGrupo == .T.) .and. (_lConta == .F.) .and. (_lSub == .F.)
		If _cGrpAtu <> SZD->ZD_GRUPO
			_lFirst  := .T.
			_lSalant := .F.
			_nTGeral := _nTGeral + _nSalant
			_nSalant := 0
		EndIf
	ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .F.)
		If _cGrpAtu <> SZD->ZD_GRUPO .or. _cCtaAtu <> SZD->ZD_CONTA
			_lFirst  := .T.
			_lSalant := .F.
			_nTGeral := _nTGeral + _nSalant
			_nSalant := 0
		EndIf
	ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .T.)
		If _cGrpAtu <> SZD->ZD_GRUPO .or. _cCtaAtu <> SZD->ZD_CONTA .or. _cSubAtu <> SZD->ZD_SBCONTA
			_lFirst  := .T.
			_lSalant := .F.
			_nTGeral := _nTGeral + _nSalant
			_nSalant := 0
		EndIf
	EndIF
	
	_cGrpAtu := SZD->ZD_GRUPO
	_cCtaAtu := SZD->ZD_CONTA
	_cSubAtu := SZD->ZD_SBCONTA
	
	//Grava Saldo Anterior no arquivo Temporario
	If _lFirst
		_fSALANT()
		_lFirst := .F.
		_lSalAnt:= .T.
	EndIf
	
	DbSelectArea("SZD")
	
	If (_lGrupo == .T.) .and. (_lConta == .F.) .and. (_lSub == .F.)
		If RecLock("TRB1",.t.)
			TRB1->GRUPO   := SZD->ZD_GRUPO
			MsUnLock()
		EndIF
	ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .F.)
		If RecLock("TRB1",.t.)
			TRB1->GRUPO   := SZD->ZD_GRUPO
			TRB1->CONTA   := SZD->ZD_CONTA
			MsUnLock()
		EndIF
	ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .T.)
		If RecLock("TRB1",.t.)
			TRB1->GRUPO   := SZD->ZD_GRUPO
			TRB1->CONTA   := SZD->ZD_CONTA
			TRB1->SBCONTA := SZD->ZD_SBCONTA
			MsUnLock()
		EndIF
	EndIf
	
	_vEntant := 0
	_vSaiant := 0
	_vEntant := iif(SZD->ZD_TIPOMOV == "E", SZD->ZD_VALOR,0)
	_vSaiant := iif(SZD->ZD_TIPOMOV == "S", SZD->ZD_VALOR,0)
	_nSalant := _nSdAnt +(_nSalant + (_vEntant - _vSaiant))
	_nSdAnt  := 0
	
	DbSelectArea("TRB1")
	If RecLock("TRB1",.f.)
		TRB1->ENTRADA := iif(SZD->ZD_TIPOMOV == "E", SZD->ZD_VALOR,0)
		TRB1->SAIDA   := iif(SZD->ZD_TIPOMOV == "S", SZD->ZD_VALOR,0)
		TRB1->SALDO   := _nSalant
		TRB1->DTMOV   := SZD->ZD_DATA
		TRB1->HISTORI := SZD->ZD_HISTORI
		TRB1->TEMMOV  := "S" //Verifica Movimentacao
		MsUnLock()
	EndIf
	
	_vTotEnt := _vTotEnt + (iif(SZD->ZD_TIPOMOV == "E",SZD->ZD_VALOR,0))
	_vTotSai := _vTotSai + (iif(SZD->ZD_TIPOMOV == "S",SZD->ZD_VALOR,0))
	
	DbSelectArea("SZD")
	DbSkip()
	
EndDo

DbSelectArea("TRB1")
DBGoTop()

_nTGeral := _nTGeral + _nSalant
_nSalant := 0


_aSaldo := {}

// Saldos Sem Movimento
_npos    := 0

DbSelectArea("SZE")
DbSetOrder(1)                                                                        
DbGotop()
Do While !eof() .and. SZE->ZE_DATA < mv_par07

    _npos := Ascan(_aSaldo,{|x| x[1]==ZE_GRUPO+ZE_CONTA+ZE_SBCONTA})
	If empty(_npos)
	   AADD(_aSaldo,{ZE_GRUPO+ZE_CONTA+ZE_SBCONTA,SZE->ZE_SALATU,;
		              ZE_GRUPO,ZE_CONTA,ZE_SBCONTA })
    Else
       _aSaldo[_npos,2] := SZE->ZE_SALATU
	EndIf
	DbSkip()

EndDo
//_aTeste:={}
DbSelectArea("TRB1")
DbSetOrder(1)
DBGoTop()
If (_lGrupo == .T.) .and. (_lConta == .F.) .and. (_lSub == .F.)
   For _nI := 1 to len (_aSaldo)
       If ! Dbseek(_aSaldo[_nI,3],.t.)
          If _aSaldo[_nI,3] >= Mv_par01 .and. ;
             _aSaldo[_nI,3] <= Mv_par02
             For _n := 1 to 2
                 If Reclock("TRB1",.t.)
                    TRB1->GRUPO   := _aSaldo[_nI,3]
                    TRB1->ENTRADA := 0
                    TRB1->SAIDA   := 0
                    TRB1->SALDO   := IIF(_n==2,_aSaldo[_nI,2],0)
                    TRB1->DTMOV   := IIF(_n==2,MV_PAR07-1,MV_PAR07)
                    TRB1->HISTORI := IIF(_n==2,"***** S A L D O   A N T E R I O R *****", "S E M   M O V I M E N T O")
                    MsUnlock()
                 EndIf
             Next
            _nTGeral := _nTGeral + _aSaldo[_nI,2]
          Endif
       Else
          If TRB1->TEMMOV <> "S"
             If Reclock("TRB1",.f.)
                TRB1->SALDO   := TRB1->SALDO + _aSaldo[_nI,2]
                MsUnlock()
                EndIf
                _nTGeral := _nTGeral + _aSaldo[_nI,2]
             EndIf
          EndIf
   Next
ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .F.)
   For _nI := 1 to len (_aSaldo)
       If !Dbseek(_aSaldo[_nI,3]+_aSaldo[_nI,4],.t.)
          If _aSaldo[_nI,3] >= Mv_par01 .and. _aSaldo[_nI,3] <= Mv_par02 .and. ;
             _aSaldo[_nI,4] >= Mv_par03 .and. _aSaldo[_nI,4] <= Mv_par04
             For _n := 1 to 2
                 If Reclock("TRB1",.t.)
                    TRB1->GRUPO   := _aSaldo[_nI,3]
                    TRB1->CONTA   := _aSaldo[_nI,4]
                    TRB1->ENTRADA := 0
                    TRB1->SAIDA   := 0
                    TRB1->SALDO   := IIF(_n==2,_aSaldo[_nI,2],0)
                    TRB1->DTMOV   := IIF(_n==2,MV_PAR07-1,MV_PAR07)
                    TRB1->HISTORI := IIF(_n==2,"***** S A L D O   A N T E R I O R *****", "S E M   M O V I M E N T O")
                    MsUnlock()
                 EndIf
             Next
            _nTGeral := _nTGeral + _aSaldo[_nI,2]
          Endif
       Else
          If TRB1->TEMMOV <> "S"
             If Reclock("TRB1",.f.)
                TRB1->SALDO   := TRB1->SALDO + _aSaldo[_nI,2]
                MsUnlock()
                EndIf
                _nTGeral := _nTGeral + _aSaldo[_nI,2]
             EndIf
          EndIf
   Next
ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .T.)
   For _nI := 1 to len (_aSaldo)
       If ! Dbseek(_aSaldo[_nI,3]+_aSaldo[_nI,4]+_aSaldo[_nI,5],.t.)
          If _aSaldo[_nI,3] >= Mv_par01 .and. _aSaldo[_nI,3] <= Mv_par02 .and.;
             _aSaldo[_nI,4] >= Mv_par03 .and. _aSaldo[_nI,4] <= Mv_par04 .and.;
             _aSaldo[_nI,5] >= Mv_par05 .and. _aSaldo[_nI,5] <= Mv_par06         
             For _n := 1 to 2
                 If Reclock("TRB1",.t.)
                    TRB1->GRUPO   := _aSaldo[_nI,3]
                    TRB1->CONTA   := _aSaldo[_nI,4]
                    TRB1->SBCONTA := _aSaldo[_nI,5]
                    TRB1->ENTRADA := 0
                    TRB1->SAIDA   := 0
                    TRB1->SALDO   := IIF(_n==2,_aSaldo[_nI,2],0)
                    TRB1->DTMOV   := IIF(_n==2,MV_PAR07-1,MV_PAR07)
                    TRB1->HISTORI := IIF(_n==2,"***** S A L D O   A N T E R I O R *****", "S E M   M O V I M E N T O")
                    MsUnlock()
                 EndIf
             Next
             _nTGeral := _nTGeral + _aSaldo[_nI,2]
          Endif
       EndIf
   Next
Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRUSAT04   บAutor  ณMicrosiga           บ Data ณ  10/02/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ saldo anterior                                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function _fSALANT()

_aSaldo  := {}
_nSdAnt  := 0
_cChave  := "SZE->ZE_GRUPO"
_cGrpAnt := _cGrpAtu
_cSub    := "left(_aSaldo[_nI,1],10)"
if _lConta
	_cSub    := "left(_aSaldo[_nI,1],20)"
	_cChave  += "+SZE->ZE_CONTA"
	_cGrpAnt += _cCtaAtu
	if _lSub
		_cSub    := "_aSaldo[_nI,1]"
		_cChave  += "+SZE->ZE_SBCONTA"
		_cGrpAnt += _cSubAtu
	endif
endif

_cChComp := _cGrpAtu + _cCtaAtu + _cSubAtu
_npos    := 1 

DbSelectArea("SZE")
DbSetOrder(1)
DbGotop()
//DbSeek(xFilial()+dtos(mv_par07)+_cChComp)
Do While !eof() .and. SZE->ZE_DATA < mv_par07
//	DbSkip(-1)
   _npos := Ascan(_aSaldo,{|x| x[1]==ZE_GRUPO+ZE_CONTA+ZE_SBCONTA})
	If empty(_npos)
		AADD(_aSaldo,{ZE_GRUPO+ZE_CONTA+ZE_SBCONTA,SZE->ZE_SALATU})
   Else
      _aSaldo[_npos,2] := SZE->ZE_SALATU
	EndIf
	DbSkip()
EndDo
AADD(_aSaldo,{replicate("*",30), 0 })
if !empty(_aSaldo)
	for _nI := 1 to len(_aSaldo)
		if &_cSub == _cGrpAnt
			_nSdAnt += _aSaldo[_nI,2]
		endif
	next
endif

If (_lGrupo == .T.) .and. (_lConta == .F.) .and. (_lSub == .F.)
	If RecLock("TRB1",.t.)
		TRB1->GRUPO   := SZD->ZD_GRUPO
		MsUnLock()
	EndIF
ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .F.)
	If RecLock("TRB1",.t.)
		TRB1->GRUPO   := SZD->ZD_GRUPO
		TRB1->CONTA   := SZD->ZD_CONTA
		MsUnLock()
	EndIF
ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .T.)
	If RecLock("TRB1",.t.)
		TRB1->GRUPO   := SZD->ZD_GRUPO
		TRB1->CONTA   := SZD->ZD_CONTA
		TRB1->SBCONTA := SZD->ZD_SBCONTA
		MsUnLock()
	EndIF
EndIf

If Reclock("TRB1",.F.)
	TRB1->ENTRADA := 0
	TRB1->SAIDA   := 0
	TRB1->SALDO   := _nSdAnt
	TRB1->DTMOV   := mv_par07 - 1
	TRB1->HISTORI := "***** S A L D O  A N T E R I O R *****"
	TRB1->TEMMOV  := "S"
	MsUnLock()
EndIf

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRUSAT04D  บAutor  ณMicrosiga           บ Data ณ  08/18/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRecalculo de Saldos                                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function RUSAT04D()

// Declaracao de variaveis
// Variaveis tipo array
Private _aSays, _aButtons
// Variaveis caractere
Private _cPergPer

// Inicializa variaveis
_aSays     := {}
_aButtons  := {}
_cPergPer  := "RUAT4D"
_nRec      := 0
_cAlias    := Alias()
mv_par01   := CtoD("")

Aadd( _aSays, OemToAnsi("Este programa tem o objetivo de recalcular os saldos dos grupos de contas, contas"))
Aadd( _aSays, OemToAnsi("e sub contas a partir da data informada."))

Aadd( _aButtons, { 5,.t., {|| RUSAT04DA()   } })
//Aadd( _aButtons, { 1,.t., {|| Processa({|lEnd| RUSAT04DB() })   } })
Aadd( _aButtons, { 1,.t., {||RUSAT04DB() } })
Aadd( _aButtons, { 2,.t., {|| FechaBatch() } })

// Exibe formulario de apresentacao da rotina
FormBatch( OemToAnsi("Recแlculo de Saldos") , _aSays, _aButtons )
	
	Return
	
	
	/*
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
	ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
	ฑฑบPrograma  ณRUSAT04DA บAutor  ณMicrosiga           บ Data ณ  08/18/02   บฑฑ
	ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
	ฑฑบDesc.     ณPergunta Data Referencia                                    บฑฑ
	ฑฑบ          ณ                                                            บฑฑ
	ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
	ฑฑบUso       ณ AP6                                                        บฑฑ
	ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
	ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
	฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
	*/
	Static Function RUSAT04DA()
	
	DbSelectArea("SX1")
	DbSetOrder(1)
	If !DbSeek(_cPergPer+"01",.t.)
		Reclock("SX1",.t.)
		SX1->X1_GRUPO   := _cPergPer
		SX1->X1_ORDEM   := "01"
		SX1->X1_PERGUNT := "Da Data         ?"
		SX1->X1_VARIAVL := "Mv_ch1"
		SX1->X1_TIPO    := "D"
		SX1->X1_TAMANHO := 8
		SX1->X1_DECIMAL := 0
		SX1->X1_PRESEL  := 0
		SX1->X1_GSC     := "G"
		SX1->X1_VALID   := ""
		SX1->X1_VAR01   := "Mv_par01"
		SX1->X1_DEF01   := ""
		SX1->X1_F3      := ""
		MsUnLock()
	EndIf
	
	Return(Pergunte(_cPergPer,.t.))
	
	/*
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
	ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
	ฑฑบPrograma  ณRUSAT04DB บAutor  ณMicrosiga           บ Data ณ  08/18/02   บฑฑ
	ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
	ฑฑบDesc.     ณProcessa Recalculo                                          บฑฑ
	ฑฑบ          ณ                                                            บฑฑ
	ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
	ฑฑบUso       ณ AP6                                                        บฑฑ
	ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
	ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
	฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
	*/
	Static Function RUSAT04DB()
	
	Local _nSalant, _cGrupo, _cConta, _cSConta , _cChave
	Local _cTipo, _dIni, _nValor
	Local _lFirst
	
	_nSalant := 0
	_lFirst  := .f.
	_cGrupo  := ""
	_cConta  := ""
	_cSConta := ""
	_cTipo   := ""
	_dIni    := Ctod("")
	_nValor  := 0
	
	// _cGrupo    - Grupo de Contas
	// _Conta     - Conta
	// _cSConta   - Sub Conta
	// _cTipo     - Tipo (E - Entrada / S - Saida)
	// _dIni      - Data do Movimento
	// _nValor    - Valor
	
	If empty(mv_par01)
		alert(OemToAnsi("Verificar Parโmetros"))
		Return(.F.)
	EndIf
	
	//Deleta todos os saldo da data informada(inclusive) em diante 
	DbSelectArea("SZE")
	DbSetOrder(1)
	DbSeek(xFilial("SZE")+ Dtos(mv_par01),.T.)
	Do While !Eof()
		If Dtos(SZE->ZE_DATA) >= Dtos(mv_par01)
			If RecLock("SZE",.f.)
				DbDelete()
				MsUnLock()
			EndIf
		EndIf
		DbSkip()
	EndDo

	DbSelectArea("SZD")
	// ZD_FILIAL+Dtos(ZD_DATA)+ZD_GRUPO+ZD_CONTA+ZD_SBCONTA
	DbSetOrder(2)
	DbGotop()
	DbSeek(xFilial("SZD")+ Dtos(mv_par01),.T.)
	
	_cGrupo    := SZD->ZD_GRUPO
	_cConta    := SZD->ZD_CONTA
	_cSConta   := SZD->ZD_SBCONTA
	_dIni      := SZD->ZD_DATA
	
	Do While !Eof()
		
		If _cGrupo  == SZD->ZD_GRUPO .and. _cConta  == SZD->ZD_CONTA .and.;
			_cSConta == SZD->ZD_SBCONTA .and. Dtos(_dIni)  == Dtos(SZD->ZD_DATA)
		
			_nValor := Iif(SZD->ZD_TIPOMOV == "E",_nValor + SZD->ZD_VALOR,_nValor - SZD->ZD_VALOR)
		
		Else
		
			If _nValor < 0
				_cTipo  := "S"
				_nValor := (_nValor * -1)
			Else
				_cTipo  := "E"
			EndIf
			U_RUSAT04X1(_cGrupo,_cConta,_cSConta,_cTipo,_dIni,_nValor)
			_cGrupo  := SZD->ZD_GRUPO
			_cConta  := SZD->ZD_CONTA
			_cSConta := SZD->ZD_SBCONTA
			_dIni    := SZD->ZD_DATA
			_cTipo   := ""
			_nValor  := 0
			DbSelectArea("SZD")
			Loop
		
		EndIf
		
		DbSelectArea("SZD")
		DbSkip()
		
	EndDo
	
	If _nValor < 0
		_cTipo  := "S"
		_nValor := (_nValor * -1)
	Else
		_cTipo  := "E"
	EndIf
	
	If !Empty(_cGrupo)
		U_RUSAT04X1(_cGrupo,_cConta,_cSConta,_cTipo,_dIni,_nValor)
	EndIf
	
	FechaBatch()
	
	Return
	
	/*
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
	ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
	ฑฑบPrograma  ณRUSAT04   บAutor  ณMicrosiga           บ Data ณ  08/26/02   บฑฑ
	ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
	ฑฑบDesc.     ณ                                                            บฑฑ
	ฑฑบ          ณ                                                            บฑฑ
	ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
	ฑฑบUso       ณ AP6                                                        บฑฑ
	ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
	ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
	฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
	*/
	User Function RUSAT04G()
	
	// Declaracao de variaveis
	Local _aCores
	Local cCadastro
	
	// Inicializa variaveis
	cCadastro := "Movimentos Caixa Gerencial"
	
	_aCores   := { { 'BR_VERDE'   , OemToAnsi("Movimento de Entrada") },;
	{ 'BR_VERMELHO', OemToAnsi("Movimento de Saํda")   },;
	{ 'BR_AMARELO' , OemToAnsi("Transfer๊ncia Origem") },;
	{ 'BR_AZUL'    , OemToAnsi("Transfer๊ncia Destino")} }
	
	// Exibe mensagen de legendas
	BrwLegenda(cCadastro,"Legenda do Browse",_aCores)
	
	Return(.t.)
	
	
	/*
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
	ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
	ฑฑบPrograma  ณRUSAT04E  บAutor  ณMicrosiga           บ Data ณ  08/17/02   บฑฑ
	ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
	ฑฑบDesc.     ณ                                                            บฑฑ
	ฑฑบ          ณ                                                            บฑฑ
	ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
	ฑฑบUso       ณ AP6                                                        บฑฑ
	ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
	ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
	฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
	*/
	Static Function RUSAT04E()
	
	DbSelectArea("SX1")
	DbSetOrder(1)
	If ! DbSeek(_cPerg+"01",.t.)
		Reclock("SX1",.t.)
		SX1->X1_GRUPO   := _cPerg
		SX1->X1_ORDEM   := "01"
		SX1->X1_PERGUNT := "Do Grupo        ?"
		SX1->X1_VARIAVL := "Mv_ch1"
		SX1->X1_TIPO    := "C"
		SX1->X1_TAMANHO := 10
		SX1->X1_DECIMAL := 0
		SX1->X1_PRESEL  := 0
		SX1->X1_GSC     := "G"
		SX1->X1_VALID   := ""
		SX1->X1_VAR01   := "Mv_par01"
		SX1->X1_DEF01   := ""
		SX1->X1_F3      := "SZA"
		MsUnLock()
	EndIf
	
	
	If ! DbSeek(_cPerg+"02",.t.)
		Reclock("SX1",.t.)
		SX1->X1_GRUPO   := _cPerg
		SX1->X1_ORDEM   := "02"
		SX1->X1_PERGUNT := "Ate o Grupo     ?"
		SX1->X1_VARIAVL := "Mv_ch2"
		SX1->X1_TIPO    := "C"
		SX1->X1_TAMANHO := 10
		SX1->X1_DECIMAL := 0
		SX1->X1_PRESEL  := 0
		SX1->X1_GSC     := "G"
		SX1->X1_VALID   := ""
		SX1->X1_VAR01   := "Mv_par02"
		SX1->X1_DEF01   := ""
		SX1->X1_F3      := "SZA"
		MsUnLock()
	EndIf
	
	
	If ! DbSeek(_cPerg+"03",.t.)
		Reclock("SX1",.t.)
		SX1->X1_GRUPO   := _cPerg
		SX1->X1_ORDEM   := "03"
		SX1->X1_PERGUNT := "Da Conta        ?"
		SX1->X1_VARIAVL := "Mv_ch3"
		SX1->X1_TIPO    := "C"
		SX1->X1_TAMANHO := 10
		SX1->X1_DECIMAL := 0
		SX1->X1_PRESEL  := 0
		SX1->X1_GSC     := "G"
		SX1->X1_VALID   := ""
		SX1->X1_VAR01   := "Mv_par03"
		SX1->X1_DEF01   := ""
		SX1->X1_F3      := "SZB"
		MsUnLock()
	EndIf
	
	
	If ! DbSeek(_cPerg+"04",.t.)
		Reclock("SX1",.t.)
		SX1->X1_GRUPO   := _cPerg
		SX1->X1_ORDEM   := "04"
		SX1->X1_PERGUNT := "Ate a Conta     ?"
		SX1->X1_VARIAVL := "Mv_ch4"
		SX1->X1_TIPO    := "C"
		SX1->X1_TAMANHO := 10
		SX1->X1_DECIMAL := 0
		SX1->X1_PRESEL  := 0
		SX1->X1_GSC     := "G"
		SX1->X1_VALID   := ""
		SX1->X1_VAR01   := "Mv_par04"
		SX1->X1_DEF01   := ""
		SX1->X1_F3      := "SZB"
		MsUnLock()
	EndIf
	
	
	If ! DbSeek(_cPerg+"05",.t.)
		Reclock("SX1",.t.)
		SX1->X1_GRUPO   := _cPerg
		SX1->X1_ORDEM   := "05"
		SX1->X1_PERGUNT := "Da Sub Conta    ?"
		SX1->X1_VARIAVL := "Mv_ch5"
		SX1->X1_TIPO    := "C"
		SX1->X1_TAMANHO := 10
		SX1->X1_DECIMAL := 0
		SX1->X1_PRESEL  := 0
		SX1->X1_GSC     := "G"
		SX1->X1_VALID   := ""
		SX1->X1_VAR01   := "Mv_par05"
		SX1->X1_DEF01   := ""
		SX1->X1_F3      := "SZC"
		MsUnLock()
	EndIf
	
	
	If ! DbSeek(_cPerg+"06",.t.)
		Reclock("SX1",.t.)
		SX1->X1_GRUPO   := _cPerg
		SX1->X1_ORDEM   := "06"
		SX1->X1_PERGUNT := "Ate a Sub Conta ?"
		SX1->X1_VARIAVL := "Mv_ch6"
		SX1->X1_TIPO    := "C"
		SX1->X1_TAMANHO := 10
		SX1->X1_DECIMAL := 0
		SX1->X1_PRESEL  := 0
		SX1->X1_GSC     := "G"
		SX1->X1_VALID   := ""
		SX1->X1_VAR01   := "Mv_par06"
		SX1->X1_DEF01   := ""
		SX1->X1_F3      := "SZC"
		MsUnLock()
	EndIf
	
	If ! DbSeek(_cPerg+"07",.t.)
		Reclock("SX1",.t.)
		SX1->X1_GRUPO   := _cPerg
		SX1->X1_ORDEM   := "07"
		SX1->X1_PERGUNT := "Da Data         ?"
		SX1->X1_VARIAVL := "Mv_ch7"
		SX1->X1_TIPO    := "D"
		SX1->X1_TAMANHO := 8
		SX1->X1_DECIMAL := 0
		SX1->X1_PRESEL  := 0
		SX1->X1_GSC     := "G"
		SX1->X1_VALID   := ""
		SX1->X1_VAR01   := "Mv_par07"
		SX1->X1_DEF01   := ""
		SX1->X1_F3      := ""
		MsUnLock()
	EndIf
	
	If ! DbSeek(_cPerg+"08",.t.)
		Reclock("SX1",.t.)
		SX1->X1_GRUPO   := _cPerg
		SX1->X1_ORDEM   := "08"
		SX1->X1_PERGUNT := "Ate a Data      ?"
		SX1->X1_VARIAVL := "Mv_ch8"
		SX1->X1_TIPO    := "D"
		SX1->X1_TAMANHO := 8
		SX1->X1_DECIMAL := 0
		SX1->X1_PRESEL  := 0
		SX1->X1_GSC     := "G"
		SX1->X1_VALID   := ""
		SX1->X1_VAR01   := "Mv_par08"
		SX1->X1_DEF01   := ""
		SX1->X1_F3      := ""
		MsUnLock()
	EndIf
	
	Return(Pergunte(_cPerg,.t.))
	
	/*
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
	ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
	ฑฑบPrograma  ณRUSAT04E  บAutor  ณMicrosiga           บ Data ณ  08/17/02   บฑฑ
	ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
	ฑฑบDesc.     ณ                                                            บฑฑ
	ฑฑบ          ณ                                                            บฑฑ
	ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
	ฑฑบUso       ณ AP6                                                        บฑฑ
	ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
	ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
	฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
	*/
	Static Function RUSAT04BA()
	
	Local _cPergBA
	_cPergBa := "RUAT4A"
	
	DbSelectArea("SX1")
	DbSetOrder(1)
	If ! DbSeek(_cPergBa+"01",.t.)
		Reclock("SX1",.t.)
		SX1->X1_GRUPO   := _cPergBa
		SX1->X1_ORDEM   := "01"
		SX1->X1_PERGUNT := "Data Referencia ?"
		SX1->X1_VARIAVL := "Mv_ch1"
		SX1->X1_TIPO    := "D"
		SX1->X1_TAMANHO := 8
		SX1->X1_DECIMAL := 0
		SX1->X1_PRESEL  := 0
		SX1->X1_GSC     := "G"
		SX1->X1_VALID   := ""
		SX1->X1_VAR01   := "Mv_par01"
		SX1->X1_DEF01   := ""
		SX1->X1_F3      := ""
		MsUnLock()
	EndIf
	
	
	If ! DbSeek(_cPergBa+"02",.t.)
		Reclock("SX1",.t.)
		SX1->X1_GRUPO   := _cPergBa
		SX1->X1_ORDEM   := "02"
		SX1->X1_PERGUNT := "Composicao      ?"
		SX1->X1_VARIAVL := "Mv_ch2"
		SX1->X1_TIPO    := "N"
		SX1->X1_TAMANHO := 1
		SX1->X1_DECIMAL := 0
		SX1->X1_PRESEL  := 1
		SX1->X1_GSC     := "C"
		SX1->X1_VALID   := ""
		SX1->X1_VAR01   := "Mv_par02"
		SX1->X1_DEF01   := "Por Grupo"
		SX1->X1_DEF02   := "Por Conta"
		SX1->X1_DEF03   := "Por Sub Conta"
		SX1->X1_F3      := ""
		MsUnLock()
	EndIf
	
	Return(Pergunte(_cPergBa,.t.))

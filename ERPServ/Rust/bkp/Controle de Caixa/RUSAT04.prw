#include "Rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCAIXA04   บ Autor ณEmerson Natali      บ Data ณ15/07/2002   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณPrograma de manutencao dos movimentos do caixinha.          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณRust Engenharia                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
// Calculo e impressao do resumo inferior na linha 960

*/
User Function CAIXA04()

Private _aStru 
Private _aCpo
Private _Tmp1
Private _cPerg    := "RUAT04"
Private cCadastro := "Movimentos"
Private cDelFunc  := ".t." 
Private aRotina   := { 	{"Pesquisar"     ,"AxPesqui"     ,0,1} ,;
							{"Visualizar"    ,"AxVisual"     ,0,2} ,;
							{"Transfer๊ncia" ,"U_CAIXA04A()" ,0,3} ,;
							{"Saldos"        ,"U_CAIXA05()"  ,0,3} ,;
							{"Caixa Resumo"  ,"U_CAIXA04B()" ,0,3} ,;
							{"Extratos"      ,"U_CAIXA04C()" ,0,3} ,;
							{"Recแlculo"     ,"U_CAIXA04D()" ,0,3} ,;
							{"Legenda"       ,"U_CAIXA04G()" ,0,3} }

Private _aCores   := {	{ 'ZD_TIPOMOV == "E" .and.   Empty(ZD_GRP_DES)' , 'BR_VERDE'   },;
						{ 'ZD_TIPOMOV == "S" .and.   Empty(ZD_GRP_DES)' , 'BR_VERMELHO'},;
						{ 'ZD_TIPOMOV == "S" .and. ! Empty(ZD_GRP_DES)' , 'BR_AMARELO' },;
						{ 'ZD_TIPOMOV == "E" .and. ! Empty(ZD_GRP_DES)' , 'BR_AZUL'    } }

Private lEnd := .F.

dbSelectArea("SZD")
dbSetOrder(1)
                   
mBrowse( 6,1,22,75,"SZD",,,,,,_aCores)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCAIXA04A  บAutor  ณLuiz Alexandre      บ Data ณ18/08/2002   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza transferencia entre sub contas.                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณRust Engenharia                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function CAIXA04A()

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
@ 117,122 To 496,800 Dialog oCAIXA04A Title OemToAnsi("Transfer๊ncia de Valores")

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
@ 170,255 BmpButton Type 1 Action (CAIXA04AA(),Close(oCAIXA04A))
//@ 170,290 BmpButton Type 2 Action Close(oCAIXA04A)

// Ativa Dialog
Activate Dialog oCAIXA04A Centered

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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ_fGrupoD()บ Autor ณEmerson Natali      บ Data ณ  23/08/2002 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida็ใo do Campo Grupo                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณRust Engenharia                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ_fContaD()บ Autor ณEmerson Natali      บ Data ณ  23/08/2002 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida็ใo do Campo Conta                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณRust Engenharia                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function _fContaD()

DbSelectArea("SZB")
DbSetOrder(2)
If !(DbSeek(xFilial("SZB")+_cGrpD+_cCtaD))
	alert(OemToAnsi("Nao existe Amarra็ใo Grupo/Conta"))
	Return(.F.)
else
	_cDesc2 := SZB->ZB_DESCRI
	OCtad:SetText(_cDesc2)
EndIf
OCtad:Refresh()

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ_fSbContaDบ Autor ณEmerson Natali      บ Data ณ  23/08/2002 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida็ใo do Campo Sub Conta                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณRust Engenharia                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function _fSbContaD()

DbSelectArea("SZC")
DbSetOrder(2)
If !(DbSeek(xFilial("SZC")+_cCtaD+_cStaD))
	alert(OemToAnsi("Nao existe Amarra็ใo Conta/Sub-Conta"))
	Return(.F.)
else
	_cDesc3 := SZC->ZC_DESCRI
	OSbcd:SetText(_cDesc3)
EndIf
OSbcd:Refresh()

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCAIXA04AA บAutor  ณMicrosiga           บ Data ณ  08/26/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Processamento do Botao Informacoes                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CAIXA04AA()

Local _nI
_nI   := 1

// Grava registro de origem
For _nI := 1 to 2
	
	// Seleciona arquivo de movimentos
	DbSelectArea("SZD")
	
	//Set Filter to ZD_FILIAL=XFILIAL("SZD")
	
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
		U_CAIXA04X1(SZD->ZD_GRUPO,SZD->ZD_CONTA,SZD->ZD_SBCONTA,SZD->ZD_TIPOMOV,SZD->ZD_DATA,SZD->ZD_VALOR)
		End Transaction
		
	EndIf
	
Next _nI

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCAIXA04X1 บAutor  ณMicrosiga           บ Data ณ  08/26/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualizacao dos Saldos SZE                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function CAIXA04X1(_cGrupo,_cConta,_cSConta,_cTipo,_dIni,_nValor)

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

Set Filter to ZE_FILIAL=XFILIAL("SZE")

If DbSeek(xFilial("SZE")+_cGrupo+_cConta+_cSConta+Dtos(_dIni),.f.)
	//Salva saldos anteriores e atuais na chave
	_nSalant := SZE->ZE_SALATU
	_nSalatu := _nSalant
	_nSalatu := iif(_cTipo=="E",_nSalatu+_nValor,_nSalatu-_nValor)
	// Realiza alteracao do saldo encontrado
	If RecLock("SZE",.f.)
		SZE->ZE_SALANT := _nSalant
		SZE->ZE_SALATU := _nSalatu
	    MsUnlock()
	EndIf
    //Salva saldo anterior na proxima data
    _nSalant := _nSalatu
    //Proxima data da chave
	DbSkip()                            
	//Atualiza saldo nas datas posteriores
	While !Eof() .and. SZE->ZE_GRUPO+SZE->ZE_CONTA+SZE->ZE_SBCONTA==_cGrupo+_cConta+_cSConta
 		If RecLock("SZE",.f.)	
			SZE->ZE_SALANT := _nSalant
			SZE->ZE_SALATU := Iif(_cTipo=="E",SZE->ZE_SALATU+_nValor,SZE->ZE_SALATU-_nValor)
			MsUnlock()
			_nSalant := SZE->ZE_SALATU
		Endif
        DbSelectArea("SZE")		
		DbSkip()
    Enddo
Else // Caso saldo nao exista Localiza saldo anterior
	While !Bof()
		DbSkip(-1)
		If (SZE->ZE_GRUPO+SZE->ZE_CONTA+SZE->ZE_SBCONTA==_cGrupo+_cConta+_cSConta .and. Dtos(ZE_DATA)<=Dtos(_dIni))
			_nSalant := SZE->ZE_SALATU
			Exit
		EndIf
	EndDo
	// Cria saldo para periodo novo
	DbSelectArea("SZE")                   

	Set Filter to ZE_FILIAL=XFILIAL("SZE")
	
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
	_nSalant := SZE->ZE_SALATU
	DbSkip()
	While !Eof() .and. SZE->ZE_GRUPO+SZE->ZE_CONTA+SZE->ZE_SBCONTA == _cGrupo+_cConta+_cSConta
		// Realiza alteracao do saldo
		If RecLock("SZE",.f.)
			// Saldo atual e anterior    
			SZE->ZE_SALANT := _nSalant
			SZE->ZE_SALATU := Iif(_cTipo=="E",SZE->ZE_SALATU+_nValor,SZE->ZE_SALATU-_nValor)
			_nSalant       := SZE->ZE_SALATU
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
ฑฑบPrograma  ณCAIXA04B  บAutor  ณMicrosiga           บ Data ณ  08/18/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRelatorio Caixa Resumo                                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function CAIXA04B()

Private _vTotEnt, _vTotSai
Private _lGrupo
Private _lConta
Private _lSub
Private _vEnt, _vSaida
Private _cBanco, _nSDant, _cTipo

DbSelectArea("SZD")
Set Filter to

DbSelectArea("SZE")
Set Filter to

DbSelectArea("SE8")
Set Filter to

_vTotEnt := 0
_vTotSai := 0

// Verifica intervalo desejado
If !CAIXA04BA()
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
Processa({|lEnd| CAIXA04BC(@lEnd)},"Gerando arquivo temporario, aguarde...")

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

Set filter to E8_FILIAL=XFILIAL("SE8")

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
@ 074,009 To 500,800 Dialog oCAIXA04B Title OemToAnsi("Refer๊ncia "+Dtoc(Mv_par01))
@ 020,002 To 195,395
@ 002,315 BmpButton Type 6 Action (RptStatus({|lEnd| CAIXA04BB(@lEnd)},"Imprimindo relat๓rio, aguarde..."),Close(oCAIXA04B))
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
Activate Dialog oCAIXA04B Centered

DbSelectArea("TRB1")
DbCloseArea()
Ferase(_Tmp1+".DBF")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCAIXA04BC บAutor  ณMicrosiga           บ Data ณ  09/04/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Processamento dos registros da parte superior do Resumo    บฑฑ
ฑฑบ          ณ de Caixa                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CAIXA04BC(lEnd)

Local _lGrupo, _lConta, _lSub, _cTipo
Local cQ := ""

_vTotEnt := 0
_vTotSai := 0

// Verifica parametros informados
_lGrupo := Iif( Mv_par02 == 1, .t., .f. )
_lConta := Iif( Mv_par02 == 2, .t., .f. )
_lSub   := Iif( Mv_par02 == 3, .t., .f. )

cQ := "SELECT ZD_FILIAL, "
If _lGrupo
	cQ += "ZD_GRUPO, ZD_DATA, "
Elseif _lConta	                 
	cQ += "ZD_GRUPO, ZD_CONTA, ZD_DATA, "
Elseif _lSub
	cQ += "ZD_GRUPO, ZD_CONTA, ZD_SBCONTA, ZD_DATA, "
Endif	
cQ += "SUM(CASE ZD_TIPOMOV WHEN 'E' THEN ZD_VALOR ELSE 0 END) AS vEnt, " 
cQ += "SUM(CASE ZD_TIPOMOV WHEN 'S' THEN ZD_VALOR ELSE 0 END) AS vSaida " 
cQ += "FROM "+RetSqlName("SZD")+" SZD "
cQ += "WHERE ZD_FILIAL = '"+xFilial("SZD")+"' "
cQ += "AND ZD_DATA = '"+Dtos(mv_par01)+"' "
cQ += "AND D_E_L_E_T_ = ' ' "
If _lGrupo
	cQ += "GROUP BY ZD_FILIAL,ZD_GRUPO,"
Elseif _lConta	                 
	cQ += "GROUP BY ZD_FILIAL,ZD_GRUPO,ZD_CONTA,"
Elseif _lSub
	cQ += "GROUP BY ZD_FILIAL,ZD_GRUPO,ZD_CONTA,ZD_SBCONTA,"
Endif	
cQ += "ZD_DATA "
If _lGrupo
	cQ += "ORDER BY ZD_FILIAL,ZD_GRUPO,"
Elseif _lConta	                 
	cQ += "ORDER BY ZD_FILIAL,ZD_GRUPO,ZD_CONTA,"
Elseif _lSub
	cQ += "ORDER BY ZD_FILIAL,ZD_GRUPO,ZD_CONTA,ZD_SBCONTA,"
Endif	
cQ += "ZD_DATA "

cQuery := ChangeQuery(cQ)
dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQ),'_TRA',.F.,.T.)                                       	

TcSetField("_TRA","vEnt" ,"N",14,2)
TcSetField("_TRA","vSaida" ,"N",14,2)
TcSetField("_TRA","ZD_DATA" ,"D")

If _lGrupo
	_cGrpAnt := _TRA->ZD_GRUPO
	_cCtaAnt := ""
	_cSubAnt := ""
Elseif _lConta	                 
	_cGrpAnt := _TRA->ZD_GRUPO
	_cCtaAnt := _TRA->ZD_CONTA
	_cSubAnt := ""
Elseif _lSub
	_cGrpAnt := _TRA->ZD_GRUPO
	_cCtaAnt := _TRA->ZD_CONTA
	_cSubAnt := _TRA->ZD_SBCONTA
Endif	
_vEnt    := 0
_vSaida  := 0
_vSaldo  := 0
_vTotEnt := 0
_vTotSai := 0
_cTipo   := "" //Tipo de Movimentacao (T=Transf, ""=Entrada e Saida)

While !Eof()
	_fGrava()
	dbSelectArea("_TRA")
	dbSkip()
Enddo
	
dbSelectArea("_TRA")
dbCloseArea()

DbSelectArea("TRB1")
DBGoTop()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ_fGrava() บAutor  ณMicrosiga           บ Data ณ  09/04/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gravacao de dados no arquivo TRB                           บฑฑ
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
		TRB1->GRUPO   := _TRA->ZD_GRUPO
		MsUnLock()
	EndIF
ElseIf (_lConta)
	DbSelectArea("TRB1")
	If RecLock("TRB1",.t.)
		TRB1->GRUPO   := _TRA->ZD_GRUPO
		TRB1->CONTA   := _TRA->ZD_CONTA
		MsUnLock()
	EndIF
ElseIf (_lSub)
	DbSelectArea("TRB1")
	If RecLock("TRB1",.t.)
		TRB1->GRUPO   := _TRA->ZD_GRUPO
		TRB1->CONTA   := _TRA->ZD_CONTA
		TRB1->SBCONTA := _TRA->ZD_SBCONTA
		MsUnLock()
	EndIF
EndIf

DbSelectArea("TRB1")
If RecLock("TRB1",.f.)
	TRB1->ENTRADA := _TRA->vEnt
	TRB1->SAIDA   := _TRA->vSaida
	TRB1->SALDO   := _TRA->vEnt - _TRA->vSaida
	TRB1->TIPOMOV := _cTipo
	MsUnLock()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCAIXA04BB บAutor  ณMicrosiga           บ Data ณ  09/04/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Impressao do Relatorio Resumo de Caixa                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CAIXA04BB(lEnd)

// Declara variaveis
Local  oFont14, oFont14N, oFont14S, oPrn
Local  nLin, nX , _nTotal
Local  lBold, lUnderL, lPixel, lPrint
Local _lGrupo, _lConta, _lSub
Local _TotEnt, _TotSai
Local _cGRPant, _cCTAant, _cSBCant, _nSaldo
Local cQ := ""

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

cQ := "SELECT ZD_FILIAL, "
cQ += "SUM(CASE ZD_TIPOMOV WHEN 'E' THEN ZD_VALOR ELSE 0 END) AS vEnt, " 
cQ += "SUM(CASE ZD_TIPOMOV WHEN 'S' THEN ZD_VALOR ELSE 0 END) AS vSaida " 
cQ += "FROM "+RetSqlName("SZD")+" SZD "
cQ += "WHERE ZD_FILIAL = '"+xFilial("SZD")+"' "
cQ += "AND ZD_DATA = '"+Dtos(mv_par01)+"' "
cQ += "AND ZD_GRP_DES = '"+Space(Len(SZD->ZD_GRP_DES))+"' "
cQ += "AND D_E_L_E_T_ = ' ' "
cQ += "GROUP BY ZD_FILIAL "

cQuery := ChangeQuery(cQ)
dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQ),'_TRA',.F.,.T.)                                       	

TcSetField("_TRA","vEnt" ,"N",14,2)
TcSetField("_TRA","vSaida" ,"N",14,2)

_TotEnt := _TRA->vEnt
_TotSai := _TRA->vSaida

dbSelectArea("_TRA")
dbCloseArea()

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
oPrn:Say(0250,0800,OemToAnsi("Data Refer๊ncia: "),oFont14N,50)
oPrn:Say(0250,1150,Transform(mv_par01,"99/99/9999"),oFont14N,50)

oPrn:Say(0250,1760,OemToAnsi("Impressใo: ")+dtoc(date())+" - "+subs(time(),1,5)+" hs",oFont14N,50)

oPrn:Say(0370,0250,OemToAnsi("Saldo do dia Anterior"),oFont14N,50)
oPrn:Say(0370,1850,Transform(_nSDant,"@E 99,999,999,999.99" ),oFont14N,50,,,1)
oPrn:Say(0565,0250,OemToAnsi("ENTRADAS"),oFont14N,50)
oPrn:Say(0565,1850,Transform(_TotEnt,"@E 99,999,999,999.99" ),oFont14N,50,,,1)
oPrn:Say(0760,0250,OemToAnsi("Sub Total (Saldo dia Anterior + Entradas)"),oFont14N,50)
oPrn:Say(0765,1850,Transform(_nSDant + _TotEnt,"@E 99,999,999,999.99" ),oFont14N,50,,,1)
oPrn:Say(0960,0250,OemToAnsi("SAIDAS"),oFont14N,50)
oPrn:Say(0960,1850,Transform(_TotSai,"@E 99,999,999,999.99" ),oFont14N,50,,,1)
oPrn:Say(1150,0250,OemToAnsi("Saldo Final (Sub-Total - Saํdas)"),oFont14N,50)
oPrn:Say(1150,1850,Transform(_nSDant + (_TotEnt - _TotSai),"@E 99,999,999,999.99" ),oFont14N,50,,,1)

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

//Set Filter to ZE_FILIAL=XFILIAL()   
                                                               
//==========================================================================================================================================
// IMPRESSAO DA PARTE INFERIOR DO RESUMO DE FECHAMENTO DE CAIXA
//==========================================================================================================================================

/*    
SELECT ZD_FILIAL, ZA_DESCRI, ZD_GRUPO,
CONVERT (NUMERIC(10,2), SUM(CASE ZD_TIPOMOV WHEN 'E' THEN ZD_VALOR ELSE 0 END)) AS 'Entradas',
CONVERT (NUMERIC(10,2), SUM(CASE ZD_TIPOMOV WHEN 'S' THEN ZD_VALOR ELSE 0 END)) AS 'Saidas',
CONVERT (NUMERIC(10,2), SUM(CASE ZD_TIPOMOV WHEN 'E' THEN ZD_VALOR ELSE 0 END)-SUM(CASE ZD_TIPOMOV WHEN 'S' THEN ZD_VALOR ELSE 0 END)) AS 'Saldo'
FROM SZD010 SZD, SZA010 SZA
WHERE SZD.D_E_L_E_T_ != '*' AND SZA.D_E_L_E_T_ != '*'
AND ZD_FILIAL = '01'
AND ZA_FILIAL = '01'
AND ZD_DATA >= '20000101'
AND ZD_DATA <= '20091230'
AND ZD_GRUPO = ZA_GRUPO
GROUP BY ZD_FILIAL,ZD_GRUPO, ZA_DESCRI
ORDER BY ZD_FILIAL,ZD_GRUPO
*/

cQ := "SELECT ZD_FILIAL, ZD_GRUPO, ZA_DESCRI, "
cQ += "SUM(CASE ZD_TIPOMOV WHEN 'E' THEN ZD_VALOR ELSE 0 END) AS vEnt, " 
cQ += "SUM(CASE ZD_TIPOMOV WHEN 'S' THEN ZD_VALOR ELSE 0 END) AS vSaida, " 
cQ += "SUM(CASE ZD_TIPOMOV WHEN 'E' THEN ZD_VALOR ELSE 0 END)-SUM(CASE ZD_TIPOMOV WHEN 'S' THEN ZD_VALOR ELSE 0 END) AS vSaldo "
cQ += "FROM "+RetSqlName("SZD")+" SZD, "+RetSqlName("SZA")+" SZA "                                                                                                        
cQ += "WHERE ZD_FILIAL = '"+xFilial("SZD")+"' "
cQ += "AND ZA_FILIAL = '"+xFilial("SZA")+"' "
cQ += "AND ZD_DATA >= '"+Dtos(ctod("01/01/01"))+"' "
cQ += "AND ZD_DATA <= '"+Dtos(mv_par01)+"' "
cQ += "AND ZD_GRUPO = ZA_GRUPO "
cQ += "AND SZD.D_E_L_E_T_ = ' ' "
cQ += "AND SZA.D_E_L_E_T_ = ' ' "
cQ += "GROUP BY ZD_FILIAL,ZD_GRUPO, ZA_DESCRI "
cQ += "ORDER BY ZD_FILIAL,ZD_GRUPO"

cQuery := ChangeQuery(cQ)
dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQ),'_TRB',.F.,.T.)                                       	

TcSetField("_TRB","vSaldo","N",14,2)

dbSelectArea("_TRB")

Do While !Eof()

	_cGrupo := _TRB->ZD_GRUPO
	_cDesc1 := _TRB->ZA_DESCRI
	_Saldo  := _TRB->vSaldo        
	
	If _Saldo > 0

		oPrn:Say(nLin,0100,_cGrupo,oFont14,50)
		oPrn:Say(nLin,0300,_cDesc1,oFont14,50)
		oPrn:Say(nLin,1850,Transform(_Saldo,"@E 99,999,999,999.99"),oFont14,50,,,1)
		nLin += 050 
	
	Endif
		
	_nTotal  := _nTotal + _Saldo

	DbSkip()	
	
EndDo

dbCloseArea()

/*

Do While !Eof()
	
	_Filial  := SZE->ZE_FILIAL
	_cGRPant := SZE->ZE_GRUPO
	_cCTAant := SZE->ZE_CONTA
	_cSBCant := SZE->ZE_SBCONTA
    _nSaldo  := 0
	totsaldo := 0
	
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
		Do While _cGRPant == SZE->ZE_GRUPO .and. _cCTAant == SZE->ZE_CONTA .and. _cSBCant == SZE->ZE_SBCONTA
			If SZE->ZE_DATA > mv_par01 
				DbSkip()
				Exit
			EndIF
			_nSaldo := SZE->ZE_SALATU
			DbSkip()
		EndDo
		If _Filial==XFILIAL("SZE")
			totSaldo := totSaldo + _nSaldo
		Endif
	EndDo
	
	If !(totsaldo == 0) .and. _Filial==XFILIAL("SZE")
		If (_lGrupo)
			DbSelectArea("SZA")
			DbSetOrder(1)
			DbSeek(xFilial("SZA")+_cGRPant)
			_cDesc1 := SZA->ZA_DESCRI
			oPrn:Say(nLin,0100,SZA->ZA_GRUPO,oFont14,50)
			oPrn:Say(nLin,0300,_cDesc1,oFont14,50)
			oPrn:Say(nLin,1850,Transform(totsaldo,"@E 99,999,999,999.99" ),oFont14,50,,,1)
		ElseIf (_lConta)
			DbSelectArea("SZB")
			DbSetOrder(1)
			DbSeek(xFilial("SZB")+_cCTAant)
			_cDesc2 := SZB->ZB_DESCRI
			oPrn:Say(nLin,0100,SZB->ZB_CONTA,oFont14,50)
			oPrn:Say(nLin,0300,_cDesc2,oFont14,50)
			oPrn:Say(nLin,1850,Transform(totsaldo,"@E 99,999,999,999.99" ),oFont14,50,,,1)
		ElseIf (_lSub)
			DbSelectArea("SZC")
			DbSetOrder(1)
			DbSeek(xFilial("SZC")+_cSBCant)
			_cDesc3 := SZC->ZC_DESCRI
			oPrn:Say(nLin,0100,SZC->ZC_SBCONTA,oFont14,50)
			oPrn:Say(nLin,0300,_cDesc3,oFont14,50)
			oPrn:Say(nLin,1850,Transform(totsaldo,"@E 99,999,999,999.99" ),oFont14,50,,,1)
		EndIf
		
		nLin += 050
		
	EndIf
	
	DbSelectArea("SZE")
	_nTotal  := _nTotal + totsaldo
	
EndDo

*/

nLin += 100
oPrn:Line(nLin,050,nLin,3200)
nLin += 050
oPrn:Say(nLin,0250,"Total",oFont14N,50)
oPrn:Say(nLin,1850,Transform(_nTotal,"@E 99,999,999,999.99" ),oFont14N,50,,,1)
nLin += 050
oPrn:Line(nLin,050,nLin,3200)

// Exibe spool de impressao
oPrn:Preview()

DbSelectArea("TRB1")
DbGotop()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCAIXA04C  บAutor  ณMicrosiga           บ Data ณ  08/17/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEssa rotina tem o objetivo de exibir os movimentos de       บฑฑ
ฑฑบ          ณacordo com os parametros informados em forma de extrato.    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function CAIXA04C()

Private _vTotEnt, _vTotSai, _vEntant, _vSaiant
Private _lGrupo, _lConta, _lSub, _nSDant
Private _cMsg, _nTGeral

// Verifica intervalo desejado
AjustaSx1()
If ! Pergunte(_cPerg,.T.)
	Return
Endif

// Verifica parametros informados
_lGrupo := IIF(mv_par09 == 1, .t., .f.)
_lConta := IIF(mv_par09 == 2, .t., .f.)
_lSub   := IIF(mv_par09 == 3, .t., .f.)

// compatibilizacao com o relatorio antigo
If _lConta
	_lGrupo := .T.
Elseif _lSub	
	_lGrupo := .T.
	_lConta := .T.	
Endif	

_nTGeral := 0
_vTotEnt := 0
_vTotSai := 0
_vEntant := 0
_vSaiant := 0
// Variavel para Saldo do Dia Anterior
_nSDant := 0

// Consistencia dos parametros informados
If ! (_lGrupo) .and. (_lConta .and. _lSub) .or.;
	(_lGrupo) .and. !(_lConta) .and. (_lSub) .or.;
	! (_lGrupo .and. _lConta) .and. (_lSub)
	_cMsg := OemToAnsi("O intervalo informado nใo ้ vแlido."+Chr(13))
	_cMsg += OemToAnsi("Verifique os parametros digitados.")
	Help(" ",1,"CAIXA04C",,_cMsg,4,1)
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

IndRegua("TRB1",_cIndTmp,_cChave,,,"Indice Temporario...")

//Processa Registro Arquivo Temporario
Processa({|lEnd| CAIXA04C1(@lEnd)},"Gerando arquivo temporario, aguarde...")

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

Set filter to E8_FILIAL=XFILIAL("SE8")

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
@ 074,009 To 500,800 Dialog oCAIXA04 Title OemToAnsi("De "+Dtoc(Mv_par07)+" at้ "+Dtoc(Mv_par08))
@ 020,002 To 195,395
@ 002,315 BmpButton Type 6 Action (RptStatus({|lEnd| CAIXA04C2(@lEnd)},"Imprimindo relat๓rio, aguarde..."),Close(oCAIXA04))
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
Activate Dialog oCAIXA04 Centered

DbSelectArea("TRB1")
DbCloseArea()
Ferase(_Tmp1+".DBF")                                 

DbSelectArea("SE8")
Set Filter to

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCAIXA04C1 บAutor  ณMicrosiga           บ Data ณ  09/06/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gerando arquivo temporario                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CAIXA04C1(lEnd)

Local cQ := ""
Local aStrucSZD := SZD->(dbStruct())
Local aStrucSZE := SZE->(dbStruct())

Private _nSalant, _aSaldo
Private _lFirst , _nTotGrp

cQ := "SELECT * "
cQ += "FROM "+RetSqlName("SZD")+" SZD "
cQ += "WHERE ZD_FILIAL = '"+xFilial("SZD")+"' "
cQ += "AND ZD_GRUPO BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
cQ += "AND ZD_CONTA BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
cQ += "AND ZD_SBCONTA BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
cQ += "AND ZD_DATA BETWEEN '"+dTos(mv_par07)+"' AND '"+dTos(mv_par08)+"' "
cQ += "AND D_E_L_E_T_ = ' ' "
If (_lGrupo == .T.) .and. (_lConta == .F.) .and. (_lSub == .F.)
	cQ += "ORDER BY ZD_FILIAL,ZD_GRUPO,ZD_DATA"
ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .F.)
	cQ += "ORDER BY ZD_FILIAL,ZD_GRUPO,ZD_CONTA,ZD_DATA"
ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .T.)
	cQ += "ORDER BY ZD_FILIAL,ZD_GRUPO,ZD_CONTA,ZD_SBCONTA,ZD_DATA"
EndIf

cQuery := ChangeQuery(cQ)
dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQ),'_TRA',.F.,.T.)                                       	

For x := 1 to Len(aStrucSZD)
	If aStrucSZD[x,2] != 'C'
		TCSetField('_TRA',aStrucSZD[x,1],aStrucSZD[x,2],aStrucSZD[x,3],aStrucSZD[x,4])
	Endif
Next x

_nSalant := 0
_lFirst  := .T.
_lSalant := .F.
_nTotGrp := 0

_cGrpAtu := _cGrpAnt := _TRA->ZD_GRUPO
_cCtaAtu := _cCtaAnt := _TRA->ZD_CONTA
_cSubAtu := _cSubAnt := _TRA->ZD_SBCONTA

Do While !eof()
	If (_lGrupo == .T.) .and. (_lConta == .F.) .and. (_lSub == .F.)
		If _cGrpAtu <> _TRA->ZD_GRUPO
			_lFirst  := .T.
			_lSalant := .F.
			_nTGeral := _nTGeral + _nSalant
			_nSalant := 0
		EndIf
	ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .F.)
		If _cGrpAtu <> _TRA->ZD_GRUPO .or. _cCtaAtu <> _TRA->ZD_CONTA		
			_lFirst  := .T.
			_lSalant := .F.
			_nTGeral := _nTGeral + _nSalant
			_nSalant := 0
		EndIf
	ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .T.)
		If _cGrpAtu <> _TRA->ZD_GRUPO .or. _cCtaAtu <> _TRA->ZD_CONTA .or. _cSubAtu <> _TRA->ZD_SBCONTA		
			_lFirst  := .T.
			_lSalant := .F.
			_nTGeral := _nTGeral + _nSalant
			_nSalant := 0
		EndIf
	EndIF
	
	_cGrpAtu := _TRA->ZD_GRUPO
	_cCtaAtu := _TRA->ZD_CONTA
	_cSubAtu := _TRA->ZD_SBCONTA
	
	//Grava Saldo Anterior no arquivo Temporario
	If _lFirst
		_fSALANT()
		_lFirst := .F.
		_lSalAnt:= .T.
	EndIf
	
	DbSelectArea("TRB1")	
	If (_lGrupo == .T.) .and. (_lConta == .F.) .and. (_lSub == .F.)
		If RecLock("TRB1",.t.)
			TRB1->GRUPO   := _TRA->ZD_GRUPO			
			MsUnLock()
		EndIF
	ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .F.)
		If RecLock("TRB1",.t.)
			TRB1->GRUPO   := _TRA->ZD_GRUPO
			TRB1->CONTA   := _TRA->ZD_CONTA
			MsUnLock()
		EndIF
	ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .T.)
		If RecLock("TRB1",.t.)
			TRB1->GRUPO   := _TRA->ZD_GRUPO
			TRB1->CONTA   := _TRA->ZD_CONTA
			TRB1->SBCONTA := _TRA->ZD_SBCONTA
			MsUnLock()
		EndIF
	EndIf
	
	_vEntant := 0
	_vSaiant := 0
	_vEntant := iif(_TRA->ZD_TIPOMOV == "E", _TRA->ZD_VALOR,0)
	_vSaiant := iif(_TRA->ZD_TIPOMOV == "S", _TRA->ZD_VALOR,0)
	_nSalant := _nSdAnt +(_nSalant + (_vEntant - _vSaiant))
	_nSdAnt  := 0
	
	If RecLock("TRB1",.f.)
		TRB1->ENTRADA := iif(_TRA->ZD_TIPOMOV == "E",_TRA->ZD_VALOR,0)
		TRB1->SAIDA   := iif(_TRA->ZD_TIPOMOV == "S",_TRA->ZD_VALOR,0)
		TRB1->SALDO   := _nSalant
		TRB1->DTMOV   := _TRA->ZD_DATA
		TRB1->HISTORI := _TRA->ZD_HISTORI
		TRB1->TEMMOV  := "S" //Verifica Movimentacao
		MsUnLock()
	EndIf
	
	_vTotEnt := _vTotEnt + (iif(_TRA->ZD_TIPOMOV == "E",_TRA->ZD_VALOR,0))
	_vTotSai := _vTotSai + (iif(_TRA->ZD_TIPOMOV == "S",_TRA->ZD_VALOR,0))
	
	DbSelectArea("_TRA")	
	DbSkip()
	
EndDo

dbSelectArea("_TRA")	
dbCloseArea()

_nTGeral := _nTGeral + _nSalant
_nSalant := 0

_aSaldo := {}

// Saldos Sem Movimento
_npos    := 0

cQ := "SELECT * "
cQ += "FROM "+RetSqlName("SZE")+" SZE "
cQ += "WHERE ZE_FILIAL = '"+xFilial("SZE")+"' "
cQ += "AND ZE_GRUPO BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
cQ += "AND ZE_CONTA BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
cQ += "AND ZE_SBCONTA BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
cQ += "AND ZE_DATA < '"+dTos(mv_par07)+"' "
cQ += "AND D_E_L_E_T_ = ' ' "
cQ += "ORDER BY ZE_FILIAL,ZE_DATA,ZE_GRUPO,ZE_CONTA,ZE_SBCONTA"

cQuery := ChangeQuery(cQ)
dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQ),'_TRD',.F.,.T.)

For x := 1 to Len(aStrucSZE)
	If aStrucSZE[x,2] != 'C'
		TCSetField('_TRD',aStrucSZE[x,1],aStrucSZE[x,2],aStrucSZE[x,3],aStrucSZE[x,4])
	Endif
Next x

Do While !eof()
    _npos := Ascan(_aSaldo,{|x| x[1]==_TRD->ZE_GRUPO+_TRD->ZE_CONTA+_TRD->ZE_SBCONTA})    
	If empty(_npos)
	   AADD(_aSaldo,{_TRD->ZE_GRUPO+_TRD->ZE_CONTA+_TRD->ZE_SBCONTA,_TRD->ZE_SALATU,_TRD->ZE_GRUPO,_TRD->ZE_CONTA,_TRD->ZE_SBCONTA})
    Else
       _aSaldo[_npos,2] := _TRD->ZE_SALATU       
	EndIf
	DbSkip()

EndDo

dbSelectArea("_TRD")
dbCloseArea()

DbSelectArea("TRB1")
DbSetOrder(1)
DBGoTop()

If (_lGrupo == .T.) .and. (_lConta == .F.) .and. (_lSub == .F.)
   For _nI := 1 to len (_aSaldo)
       If !Dbseek(_aSaldo[_nI,3],.t.)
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
ฑฑบPrograma  ณ_fSALANT  บAutor  ณMicrosiga           บ Data ณ  10/02/02   บฑฑ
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

Local cQ := ""
Local aStrucSZE := SZE->(dbStruct())

_aSaldo  := {}
_nSdAnt  := 0
_cGrpAnt := _cGrpAtu
_cSub    := "left(_aSaldo[_nI,1],10)"
if _lConta
	_cSub    := "left(_aSaldo[_nI,1],20)"
	_cGrpAnt += _cCtaAtu
	if _lSub
		_cSub    := "_aSaldo[_nI,1]"
		_cGrpAnt += _cSubAtu
	endif
endif

_npos    := 1 

cQ := "SELECT * "
cQ += "FROM "+RetSqlName("SZE")+" SZE "
cQ += "WHERE ZE_FILIAL = '"+xFilial("SZE")+"' "
cQ += "AND ZE_GRUPO BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
cQ += "AND ZE_CONTA BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
cQ += "AND ZE_SBCONTA BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
cQ += "AND ZE_DATA < '"+dTos(mv_par07)+"' "
cQ += "AND D_E_L_E_T_ = ' ' "
cQ += "ORDER BY ZE_FILIAL,ZE_DATA,ZE_GRUPO,ZE_CONTA,ZE_SBCONTA"

cQuery := ChangeQuery(cQ)
dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQ),'_TRD',.F.,.T.)

For x := 1 to Len(aStrucSZE)
	If aStrucSZE[x,2] != 'C'
		TCSetField('_TRD',aStrucSZE[x,1],aStrucSZE[x,2],aStrucSZE[x,3],aStrucSZE[x,4])
	Endif
Next x

While !eof() 
   _npos := Ascan(_aSaldo,{|x| x[1]==_TRD->ZE_GRUPO+_TRD->ZE_CONTA+_TRD->ZE_SBCONTA})   
	If empty(_npos)
		AADD(_aSaldo,{_TRD->ZE_GRUPO+_TRD->ZE_CONTA+_TRD->ZE_SBCONTA,_TRD->ZE_SALATU})
   	Else
      _aSaldo[_npos,2] := _TRD->ZE_SALATU
	EndIf
	DbSkip()
EndDo

AADD(_aSaldo,{replicate("*",30), 0 })

dbSelectArea("_TRD")
dbCloseArea()

if !empty(_aSaldo)
	for _nI := 1 to len(_aSaldo)
		if &_cSub == _cGrpAnt
			_nSdAnt += _aSaldo[_nI,2]
		endif
	next
endif

DbSelectArea("TRB1")
If (_lGrupo == .T.) .and. (_lConta == .F.) .and. (_lSub == .F.)
	If RecLock("TRB1",.t.)
		TRB1->GRUPO   := _TRA->ZD_GRUPO		
		MsUnLock()
	EndIF
ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .F.)
	If RecLock("TRB1",.t.)
		TRB1->GRUPO   := _TRA->ZD_GRUPO
		TRB1->CONTA   := _TRA->ZD_CONTA
		MsUnLock()
	EndIF
ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .T.)
	If RecLock("TRB1",.t.)
		TRB1->GRUPO   := _TRA->ZD_GRUPO
		TRB1->CONTA   := _TRA->ZD_CONTA
		TRB1->SBCONTA := _TRA->ZD_SBCONTA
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
ฑฑบPrograma  ณCAIXA04C2 บAutor  ณMicrosiga           บ Data ณ  09/06/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Impressao do Relatorio Extrato                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CAIXA04C2(lEnd)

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
oPrn:Say(0370,1600,OemToAnsi("Entrada"),oFont09,50)
oPrn:Say(0370,1850,OemToAnsi("Saํda"),oFont09,50)
oPrn:Say(0370,2050,OemToAnsi("Saldo"),oFont09,50)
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
      oPrn:Say(0370,1600,OemToAnsi("Entrada"),oFont09,50)
      oPrn:Say(0370,1850,OemToAnsi("Saํda"),oFont09,50)
      oPrn:Say(0370,2050,OemToAnsi("Saldo"),oFont09,50)
      nLin := 0450
	  If (_lGrupo == .T.) .and. (_lConta == .F.) .and. (_lSub == .F.)
	     DbSelectArea("SZA")
		 DbSetOrder(1)
		 DbSeek(xFilial("SZA")+TRB1->GRUPO)
		 _cDesc1 := Alltrim(SZA->ZA_DESCRI)
		 oPrn:Say(nLin,0100,"Grupo:",oFont08,50)
		 oPrn:Say(nLin,0250,_cDesc1,oFont08,50)
		 nLin += 50
	  ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .F.)
	     DbSelectArea("SZA")
		 DbSetOrder(1)
		 DbSeek(xFilial("SZA")+TRB1->GRUPO)
		 _cDesc1 := Alltrim(SZA->ZA_DESCRI)
		 oPrn:Say(nLin,0100,"Grupo:",oFont08,50)
		 oPrn:Say(nLin,0250,_cDesc1,oFont08,50)
		 nLin += 50
		 DbSelectArea("SZB")
		 DbSetOrder(1)
		 DbSeek(xFilial("SZB")+TRB1->CONTA)
		 _cDesc2 := Alltrim(SZB->ZB_DESCRI)
		 oPrn:Say(nLin,0100,"Conta:",oFont08,50)
		 oPrn:Say(nLin,0250,_cDesc2,oFont08,50)
		 nLin += 50
	  ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .T.)
		 DbSelectArea("SZA")
		 DbSetOrder(1)
		 DbSeek(xFilial("SZA")+TRB1->GRUPO)
		 _cDesc1 := Alltrim(SZA->ZA_DESCRI)
		 oPrn:Say(nLin,0100,"Grupo:",oFont08,50)
		 oPrn:Say(nLin,0250,_cDesc1,oFont08,50)
		 nLin += 50
		 DbSelectArea("SZB")
		 DbSetOrder(1)
		 DbSeek(xFilial("SZB")+TRB1->CONTA)
		 _cDesc2 := Alltrim(SZB->ZB_DESCRI)
		 oPrn:Say(nLin,0100,"Conta:",oFont08,50)
		 oPrn:Say(nLin,0250,_cDesc2,oFont08,50)
		 nLin += 50
		 DbSelectArea("SZC")
		 DbSetOrder(1)
		 DbSeek(xFilial("SZC")+TRB1->SBCONTA)
		 _cDesc3 := Alltrim(SZC->ZC_DESCRI)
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
			    oPrn:Say(nLin,0100,"Total - "+_cDesc1+" - "+_cDesc2,oFont08,50)
			ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .T.)
			    oPrn:Say(nLin,0100,"Total - "+_cDesc1+" - "+_cDesc2+ " - "+_cDesc3,oFont08,50)
			EndIf    
			oPrn:Say(nLin,1700,Transform(_nEntrada  ,"@E 999,999.99"),oFont09N,50,,,1)
			oPrn:Say(nLin,1900,Transform(_nSaida    ,"@E 999,999.99"),oFont09N,50,,,1)
				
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
			_cDesc1 := Alltrim(SZA->ZA_DESCRI)
			oPrn:Say(nLin,0100,"Grupo:",oFont08,50)
			oPrn:Say(nLin,0250,_cDesc1,oFont08,50)
			nLin += 50
		ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .F.)
			DbSelectArea("SZA")
			DbSetOrder(1)
			DbSeek(xFilial("SZA")+TRB1->GRUPO)
			_cDesc1 := Alltrim(SZA->ZA_DESCRI)
			oPrn:Say(nLin,0100,"Grupo:",oFont08,50)
			oPrn:Say(nLin,0250,_cDesc1,oFont08,50)
			nLin += 50
			DbSelectArea("SZB")
			DbSetOrder(1)
			DbSeek(xFilial("SZB")+TRB1->CONTA)
			_cDesc2 := Alltrim(SZB->ZB_DESCRI)
			oPrn:Say(nLin,0100,"Conta:",oFont08,50)
			oPrn:Say(nLin,0250,_cDesc2,oFont08,50)
			nLin += 50
		ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .T.)
			DbSelectArea("SZA")
			DbSetOrder(1)
			DbSeek(xFilial("SZA")+TRB1->GRUPO)
			_cDesc1 := Alltrim(SZA->ZA_DESCRI)
			oPrn:Say(nLin,0100,"Grupo:",oFont08,50)
			oPrn:Say(nLin,0250,_cDesc1,oFont08,50)
			nLin += 50
			DbSelectArea("SZB")
			DbSetOrder(1)
			DbSeek(xFilial("SZB")+TRB1->CONTA)
			_cDesc2 := Alltrim(SZB->ZB_DESCRI)
			oPrn:Say(nLin,0100,"Conta:",oFont08,50)
			oPrn:Say(nLin,0250,_cDesc2,oFont08,50)
			nLin += 50
			DbSelectArea("SZC")
			DbSetOrder(1)
			DbSeek(xFilial("SZC")+TRB1->SBCONTA)
			_cDesc3 := Alltrim(SZC->ZC_DESCRI)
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
	oPrn:Say(nLin,1700,Transform(TRB1->ENTRADA,"@Z@E 999,999.99"),oFont08,50,,,1)
	oPrn:Say(nLin,1900,Transform(TRB1->SAIDA  ,"@Z@E 999,999.99"),oFont08,50,,,1)
	_vEntant := 0
	_vSaiant := 0
	_vEntant := TRB1->ENTRADA
	_vSaiant := TRB1->SAIDA
	_nSDant  := _nSDant + (_vEntant - _vSaiant)
	oPrn:Say(nLin,2100,Transform(TRB1->SALDO ,"@E 999,999.99"),oFont08,50,,,1)
	
	DbSelectArea("TRB1")
	DbSkip()
	nLin += 50
	
EndDo

If !(_nEntrada == 0 .and. _nSaida == 0)
    If (_lGrupo == .T.) .and. (_lConta == .F.) .and. (_lSub == .F.)
       oPrn:Say(nLin,0100,"Total - "+_cDesc1,oFont09N,50)
    ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .F.)
       oPrn:Say(nLin,0100,"Total - "+_cDesc1+" - "+_cDesc2,oFont09N,50)
    ElseIf (_lGrupo == .T.) .and. (_lConta == .T.) .and. (_lSub == .T.)
       oPrn:Say(nLin,0100,"Total - "+_cDesc1+" - "+_cDesc2+" - "+_cDesc3,oFont09N,50)
    EndIf    
	oPrn:Say(nLin,1700,Transform(_nEntrada  ,"@E 999,999.99"),oFont09N,50,,,1)
	oPrn:Say(nLin,1900,Transform(_nSaida    ,"@E 999,999.99"),oFont09N,50,,,1)
EndIf
oPrn:Line(3000,0050,3000,2300)
oPrn:Say(3000,0100,OemToAnsi("Total Geral"),oFont09N,50)
//@Z - Nao imprime o campo quando o valor e 0(zero)
oPrn:Say(3000,1700,Transform(_vTotEnt,"@E 999,999.99"),oFont09N,50,,,1)
oPrn:Say(3000,1900,Transform(_vTotSai,"@E 999,999.99"),oFont09N,50,,,1)
oPrn:Say(3000,2100,Transform(_nTGeral,"@E 999,999.99"),oFont09N,50,,,1)

// Exibe spool de impressao
oPrn:Preview()

DbSelectArea("TRB1")
DbGotop()

DbSelectArea("SZD")
Set Filter to

DbSelectArea("SZE")
Set Filter to

DbSelectArea("SE8")
Set Filter to

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCAIXA04D  บAutor  ณMicrosiga           บ Data ณ  08/18/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRecalculo de Saldos                                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function CAIXA04D()

Local cUser    := __cUserID                                     
// Declaracao de variaveis
// Variaveis tipo array
Private _aSays, _aButtons
// Variaveis caractere
Private _cPergPer

// Inicializa variaveis
nOpca      := 0
_aSays     := {}
_aButtons  := {}
_cPergPer  := "RUAT4D"
_nRec      := 0
_cAlias    := Alias()
mv_par01   := CtoD("")

Aadd( _aSays, OemToAnsi("Este programa tem o objetivo de recalcular os saldos dos grupos de contas, contas"))
Aadd( _aSays, OemToAnsi("e sub contas a partir da data informada."))

Aadd( _aButtons, { 5,.t., {|| CAIXA04DA()  } })
//Aadd( _aButtons, { 1,.t., {|| CAIXA04DB()  } })
Aadd( _aButtons, { 1,.t., {|o| nOpca:= 1,o:oWnd:End()  } })
Aadd( _aButtons, { 2,.t., {|| FechaBatch() } })

// Exibe formulario de apresentacao da rotina
FormBatch( OemToAnsi("Recแlculo de Saldos") , _aSays, _aButtons )

If nOpcA == 1 
    _cUser:=GetMv("MV_USERCAI")   // Parโmetro que autoriza o usuแrio a fazer o recalculo - George - 27/03/13
   
    IF cUser $ _cUser			// George - 27/03/13
    /*
	If cUser <> "000118"  // george
		msgstop("O uso dessa rotina se encontra suspenso temporariamente!")
	Else
		Processa({|lEnd| CAIXA04DB()})
	Endif
	*/   
		Processa({|lEnd| CAIXA04DB()})
	else 
		msgstop("Usuแrio nใo autorizado para executar esta rotina!")
	endif
Endif
	
Return
	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCAIXA04DA บAutor  ณMicrosiga           บ Data ณ  08/18/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPergunta Data Referencia                                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CAIXA04DA()

Local aArea := GetArea()	
PutSx1(_cPergPer,"01","Da Data  ?","","",        "mv_ch01","D",08,0,0,"G","","","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","","")
RestArea(aArea)
  
/*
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
*/

Return(Pergunte(_cPergPer,.t.)) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCAIXA04DB บAutor  ณMicrosiga           บ Data ณ  08/18/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณProcessa Recalculo                                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CAIXA04DB()
	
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
	
//Deleta todos os saldos da data informada(inclusive) em diante 
DbSelectArea("SZE")
DbSetOrder(1)

Set Filter to ZE_FILIAL=XFILIAL()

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

Procregua( Reccount() )
DbGotop()      

Set Filter to ZD_FILIAL=XFILIAL("SZD")

DbSeek(xFilial("SZD")+Dtos(mv_par01),.T.)

_cGrupo    := SZD->ZD_GRUPO
_cConta    := SZD->ZD_CONTA
_cSConta   := SZD->ZD_SBCONTA
_dIni      := SZD->ZD_DATA
	                 
Do While !Eof()
	If _cGrupo==SZD->ZD_GRUPO .and. _cConta==SZD->ZD_CONTA .and. _cSConta==SZD->ZD_SBCONTA .and. Dtos(_dIni)==Dtos(SZD->ZD_DATA)
		_nValor := Iif(SZD->ZD_TIPOMOV=="E",_nValor+SZD->ZD_VALOR,_nValor-SZD->ZD_VALOR)
	Else
		If _nValor<0
			_cTipo  := "S"
			_nValor := (_nValor * -1)
		Else
			_cTipo  := "E"
		EndIf
		U_CAIXA04X1(_cGrupo,_cConta,_cSConta,_cTipo,_dIni,_nValor)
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
	INCPROC()
EndDo
If _nValor < 0
	_cTipo  := "S"
	_nValor := (_nValor * -1)
Else
	_cTipo  := "E"
EndIf
If !Empty(_cGrupo)
	U_CAIXA04X1(_cGrupo,_cConta,_cSConta,_cTipo,_dIni,_nValor)
EndIf
//FechaBatch()
Return
	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ CAIXA04G บAutor  ณMicrosiga           บ Data ณ  08/26/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Legendas                                                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function CAIXA04G()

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
ฑฑบPrograma  ณAjustaSX1 บAutor  ณMicrosiga           บ Data ณ  08/17/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ajusta perguntas dos parametros                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustaSX1()

Private aArea := GetArea()
PutSx1(_cPerg,"01","Do Grupo ?   ","","",     "mv_ch01","C",10,0,0,"G","","","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","SZA","","","","")
PutSx1(_cPerg,"02","Ate o Grupo ?","","",     "mv_ch02","C",10,0,0,"G","","","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","SZA","","","","")
PutSx1(_cPerg,"03","Da Conta ?","","",        "mv_ch03","C",10,0,0,"C","","","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","SZB","","","","","","","")
PutSx1(_cPerg,"04","Ate a Conta ?","","",     "mv_ch04","C",10,0,0,"C","","","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","SZB","","","","","","","")
PutSx1(_cPerg,"05","Da Sub Conta ?   ","","", "mv_ch05","C",10,0,0,"G","","","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","SZC","","","","")
PutSx1(_cPerg,"06","Ate a Sub Conta ?","","", "mv_ch06","C",10,0,0,"G","","","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","SZC","","","","")
PutSx1(_cPerg,"07","Da Data  ?","","",        "mv_ch07","D",08,0,0,"G","","","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","","","")
PutSx1(_cPerg,"08","Ate Data ?","","",        "mv_ch08","D",08,0,0,"G","","","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","","","")
//PutSx1(_cPerg,"09","Composicao ?     ","","", "mv_ch09","N",01,0,3,"C","","","","mv_par09","Por Grupo ","Por Grupo","Por Grupo ","","","Por Conta ","Por Conta ","Por Conta ","","","Por Sub Conta","Por Sub Conta","Por Sub Conta","","","","","","","","","","","","","","")

RestArea(aArea)

Return
	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCAIXA04BA บAutor  ณMicrosiga           บ Data ณ  08/17/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ajusta perguntas para parametros do relatorio resumo caixa บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CAIXA04BA()

Local aArea := GetArea()
_cPergBa := "RUAT5A"

PutSx1(_cPergBa,"01","Data Referencia ?","","", "mv_ch01","D",08,0,0,"G","","","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","","")
PutSx1(_cPergBa,"02","Composicao ?     ","","", "mv_ch02","N",01,0,01,"C","","","","mv_par02","Por Grupo ","Por Grupo","Por Grupo ","","","Por Conta ","Por Conta ","Por Conta ","","","Por Sub Conta","Por Sub Conta","Por Sub Conta","","","","","","","","","","","","","","")

RestArea(aArea)

Return(Pergunte(_cPergBa,.t.))

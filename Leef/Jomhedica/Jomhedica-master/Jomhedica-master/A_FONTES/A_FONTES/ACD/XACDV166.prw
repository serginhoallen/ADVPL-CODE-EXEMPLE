#INCLUDE "PROTHEUS.CH"
#INCLUDE "APVT100.CH"
#INCLUDE "ACDV166.CH"

Static __nSem:=0
Static __PulaItem := .F.
Static __aOldTela :={}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACDV166    ³ Autor ³ Desenv.    ACD      ³ Data ³ 17/06/01 	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Movimentacao interna de produtos                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ ExpC1 = Caso queira padronizar programas de movimentacao in³±±
±±³          ³         terna deve passar o nome do programa               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	     ³ SIGAACD                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ACDV166()
Local aTela
Local nOpc 

If ACDGet170()
	Return ACDV166X(0)
EndIf
aTela := VtSave()
VTCLear()
If Vtmodelo()=="RF"
	@ 0,0 VTSAY STR0001 //"Separacao"
	@ 1,0 VTSay STR0002 //"Selecione:"
	nOpc:=VTaChoice(3,0,6,VTMaxCol(),{STR0003,STR0004,STR0005,STR0006}) //"Ordem de Separacao"###"Pedido de Venda"###"Nota Fiscal"###"Ordem Producao"
ElseIf VtModelo()=="MT44"
	@ 0,0 VTSAY STR0007 //"Expedicao"
	@ 1,0 VTSay STR0002 //"Selecione:"
	nOpc:=VTaChoice(0,20,1,39,{STR0003,STR0004,STR0005,STR0006}) //"Ordem de Separacao"###"Pedido de Venda"###"Nota Fiscal"###"Ordem Producao"
ElseIf VtModelo()=="MT16"
	@ 0,0 VTSAY STR0008 //"Expedicao Selecione"
	nOpc:=VTaChoice(1,0,1,19,{STR0003,STR0004,STR0005,STR0006}) //"Ordem de Separacao"###"Pedido de Venda"###"Nota Fiscal"###"Ordem Producao"
EndIf

VtRestore(,,,,aTela)
If nOpc == 1 // por ordem de separacao
	u_ACDV166A()
ElseIf nOpc == 2 // por pedido de venda
	u_ACDV166B()
ElseIf nOpc == 3 // por Nota Fiscal
	ACDV166C()
ElseIf nOpc == 4 // por Ordem de producao
	ACDV166D()
EndIf
Return 1

User Function ACDV166A()
ACDV166X(1)
Return
User Function ACDV166B()
ACDV166X(2)
Return
User Function ACDV166C()
ACDV166X(3)
Return
User Function ACDV166D()
ACDV166X(4)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ACDV166X ³ Autor ³ ACD                   ³ Data ³ 12/02/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Separacao                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACDV166X(nOpc)
Local ckey04  := VTDescKey(04)
Local ckey09  := VTDescKey(09)
Local ckey12  := VTDescKey(12)
Local cKey16  := VTDescKey(16)
Local cKey22  := VTDescKey(22)
Local cKey24  := VTDescKey(24)
Local cKey21  := VTDescKey(21)
Local bkey04  := VTSetKey(04)
Local bkey09  := VTSetKey(09)
Local bkey12  := VTSetKey(12)
Local bkey16  := VTSetKey(16)
Local bKey22  := VTSetKey(22)
Local bKey24  := VTSetKey(24)
Local bKey21  := VTSetKey(21)
Local lRetPE  := .T.
Local lACD166VL     := ExistBlock("ACD166VL")
Local lACD166VI     := ExistBlock("ACD166VI")
Private cCodOpe     := CBRetOpe()
Private cImp        := CBRLocImp("MV_IACD01")
Private cNota
Private lMSErroAuto := .F.
Private lMSHelpAuto := .t.
Private lExcluiNF   := .f.
Private lForcaQtd   := GetMV("MV_CBFCQTD",,"2") =="1"
Private lEtiProduto := .F.			//Indica se esta lendo etiqueta de produto
Private cDivItemPv  := Alltrim(GetMV("MV_DIVERPV"))
Private cPictQtdExp := PesqPict("CB8","CB8_QTDORI")
Private cArmazem    := Space(Tamsx3("B1_LOCPAD")[1])
Private cEndereco   := Space(15)
Private nSaldoCB8   := 0
Private cVolume     := Space(10)
Private cCodSep     := Space(6)

If Type("cOrdSep")=="U"
	Private cOrdSep := Space(6)
EndIf

__aOldTela :={}
__nSem := 0 // variavel static do fonte para controle de semaforo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Validacoes                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cCodOpe)
	VTAlert(STR0009,STR0010,.T.,4000,3) //"Operador nao cadastrado"###"Aviso"
	Return 10 // valor necessario para finalizar o acv170
EndIf
CB5->(DbSetOrder(1))
If !CB5->(DbSeek(xFilial("CB5")+cImp))  //cadastro de locais de impressao
	VtBeep(3)
	VtAlert(STR0011,STR0010,.t.) //"O conteudo informado no parametro MV_IACD01 deve existir na tabela CB5."###"Aviso"
	Return 10 // valor necessario para finalizar o acv170
EndIf

//Verifica se foi chamado pelo programa ACDV170 e se ja foi separado
If ACDGet170() .AND. CB7->CB7_STATUS >= "2"
	If !A170SLProc()
		//Nao eh necessario  liberar o semaforo pois ainda nao criou nada
		Return 1
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ativa/Destativa a tecla avanca e retrocesa                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	A170ATVKeys(.t.,.f.)	 //Ativa tecla avanca e desativa tecla retrocede
ElseIf ACDGet170()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Desativa as teclas de retrocede e avanca                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	A170ATVKeys(.f.,.f.)
EndIf

VTClear()
If VtModelo()=="RF"
	@ 0,0 VtSay STR0001 //"Separacao"
EndIf
If ! CBSolCB7(nOpc,{|| VldCodSep()})
	Return MSCBASem() // valor necessario para finalizar o acv170 e liberar o semaforo
EndIf

If Empty(cOrdSep)
	cCodSep := CB7->CB7_ORDSEP
Else
	cCodSep := cOrdSep
EndIf

If (CB7->CB7_STATUS == "2" .Or. (CBUltExp(CB7->CB7_TIPEXP) $ "00*01*07*")) .And. Separou()
	VTAlert(STR0012,STR0010,.t.,4000,3) //"Processo de separacao finalizado"###"Aviso"
	If lACD166VL
		lRetPe := ExecBlock("ACD166VL")
		lRetPe := If(ValType(lRetPe)=="L",lRetPe,.T.)
	EndIf
	If lRetPe .And. VTYesNo(STR0013,STR0014,.T.) //"Deseja estornar a separacao ?"###"Atencao"
		If "07" $ CB7->CB7_TIPEXP .AND. CB7->CB7_REQOP == "1"
			RequisitOP(.t.)
		EndIf
		VTSetKey(09,{|| Informa()},STR0015) //"Informacoes"
		Estorna()
		vtsetkey(09,bkey09,cKey09)
		MSCBASem()
		Return FimProcesso()
	EndIf
EndIf

VTSetKey(09,{|| Informa()},STR0015) //"Informacoes"
VTSetKey(24,{|| Estorna()},STR0016) //"Estorna"
If VtModelo() # "RF"
	vtsetkey(21,{|| UltTela()},STR0017) //"Ultima Tela"
EndIf
If "01" $ CB7->CB7_TIPEXP
	VTSetKey(22,{|| Volume()} ,STR0018) //"Volume"
EndIf

IniProcesso()

//fluxo da separacao
CB8->(DbSetOrder(7))
CB8->(DbSeek(xFilial("CB8")+cCodSep))
While CB8->(! Eof() .and. CB8_FILIAL+CB8_ORDSEP ==xFilial("CB8")+cCodSep)
	__PulaItem := .F.
	If Empty(CB8->CB8_SALDOS) // ja separado
		CB8->(DbSkip())
		Loop
	EndIf
	If ! Empty(CB8->CB8_OCOSEP) // com ocorrencia
		CB8->(DbSkip())
		Loop
	EndIf
	If lACD166VI
		lRetPe := ExecBlock("ACD166VI")
		lRetPe := If(ValType(lRetPe)=="L",lRetPe,.T.)
		If !lRetPe
			CB8->(DbSkip())
			Loop
		Endif
	EndIf
	If ! Volume(Empty(cVolume))
		If VTYesNo(STR0019,STR0014,.T.) //"Confirma a saida?"###"Atencao"
			Exit
		EndIf
		Loop
	EndIf
	If ! Endereco()
		Exit
	EndIf
	If ! Tela()
		Exit
	EndIf
	VTSetKey(16,{|| PulaItem()},STR0020) //"Pula"

	If UsaCb0("01") //Quando utiliza codigo interno
		VTSetKey(04,{|| ACDV210() },STR0021) //"Div.Etiqueta"
		VTSetKey(12,{|| ACDV240() },STR0022) //"Div.Pallet"

		If CBProdUnit(CB8->CB8_PROD) // etiqueta do produto
			If ! EtiProduto()
				Exit
			EndIf
		Else  // produto a granel etiqueta da caixa
			If ! EtiCaixa()
				Exit
			EndIf
			If ! EtiAvulsa()
				Exit
			EndIf
		EndIf
	Else  // somente para codigo natural ou EAN
		If ! EtiProduto()
			Exit
		EndIf
	EndIf
	VTSetKey(16,Nil)

	//E necessario para os casos em que tem estorno.
	CB8->(DbSeek(xFilial("CB8")+cCodSep))
EndDo
vtsetkey(04,bkey04,cKey04)
vtsetkey(09,bkey09,cKey09)
vtsetkey(12,bkey12,cKey12)
vtsetkey(16,bkey16,cKey16)
vtsetkey(22,bkey22,cKey22)
vtsetkey(21,bkey21,cKey21)
MSCBASem() // valor necessario para finalizar o acv170 e liberar o semaforo
Return FimProcesso()









//============================================================================================
// FUNCOES REVISADAS
//============================================================================================
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ Separou  ³ Autor ³ ACD                   ³ Data ³ 06/02/05      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Verifica se todos os itens da Ordem de Separacao foram separados³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAACD                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Separou()
Local lRet:= .t.
Local lV166SPOK
Local aCB8	:= CB8->(GetArea('CB8'))

CB8->(DBSetOrder(1))
CB8->(DbSeek(xFilial("CB8")+cOrdSep))
While CB8->(! Eof() .and. CB8_FILIAL+CB8_ORDSEP == xFilial("CB8")+cOrdSep)
	If !Empty(CB8->CB8_OCOSEP) .AND. Alltrim(CB8->CB8_OCOSEP) == cDivItemPv
		CB8->(DbSkip())
		Loop
	EndIf
	If CB8->CB8_SALDOS > 0
		lRet:= .f.
		Exit
	EndIf
	CB8->(DbSkip())
EndDo
If ExistBlock("V166SPOK")
	lV166SPOK:= ExecBlock("V166SPOK",.f.,.f.)
	If(ValType(lV166SPOK)=="L",lRet:= lV166SPOk,lRet)
EndIf	
CB8->(RestArea(aCB8))
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ IniProcesso³ Autor ³ ACD                 ³ Data ³ 03/02/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Expedicao                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function IniProcesso()
RecLock("CB7",.f.)
// AJUSTE DO STATUS
If CB7->CB7_STATUS == "0" .or. Empty(CB7->CB7_STATUS) // nao iniciado
	CB7->CB7_STATUS := "1"  // em separacao
	CB7->CB7_DTINIS := dDataBase
	CB7->CB7_HRINIS := StrTran(Time(),":","")
EndIf
CB7->CB7_STATPA := " "  // se estiver pausado tira o STATUS  de pausa
CB7->CB7_CODOPE := cCodOpe
CB7->(MsUnlock())
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ FimProcesso³ Autor ³ ACD                 ³ Data ³ 03/02/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Finaliza o processo de separacao                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FimProcesso()
Local lDiverg := .f.
Local lRet    := .t.
Local nSai    := 1
Local cStatus := "2"

If !Empty(CB7->CB7_OP) .Or. CBUltExp(CB7->CB7_TIPEXP) $ "00*01*"
	cStatus := "9"
EndIf

//  inicio esta implemntacao dever ser melhor analisada
If	CB7->CB7_ORIGEM == "1" .And. CB7->CB7_DIVERG == "1"
	CB8->(DbSetOrder(1))
	CB8->(DbSeek(xFilial("CB8")+CB7->CB7_ORDSEP))
	While CB8->(!Eof() .and. CB8_ORDSEP == CB7->CB7_ORDSEP)
		If	Empty(CB8->CB8_OCOSEP)
			CB8->(DbSkip())
			Loop
		Endif
		If	AllTrim(CB8->CB8_OCOSEP) # cDivItemPv .And. SuperGetMV("MV_ACDOCSE",.F.,"S")=="S"
			RecLock("CB8",.f.)
			CB8->CB8_OCOSEP:= " "
			CB8->(MsUnlock())
		Else
			lDiverg:= .t.
		EndIf
		CB8->(DbSkip())
	EndDo
	If	!lDiverg
		RecLock("CB7",.f.)
		CB7->CB7_DIVERG := " "
		CB7->(MsUnlock())
	EndIf
EndIf
//  fim  esta implemntacao dever ser melhor analisada

If Separou()
	If "07" $ CB7->CB7_TIPEXP
		If !(lRet:=RequisitOP())
			Reclock("CB7",.f.)
			CB7->CB7_STATUS := "1"  // separando
			CB7->CB7_STATPA := "1"  // Em pausa
			CB7->CB7_DTFIMS := Ctod("  /  /  ")
			CB7->CB7_HRFIMS := "     "
			nSai := 10
			VTAlert(STR0132,STR0010,.t.,4000,3) //"Problemas na Requisicao dos itens"###"Aviso"
		EndIf
	EndIf
	If lRet
		Reclock("CB7",.f.)
		CB7->CB7_STATUS := cStatus   //  "2" -- separacao finalizada
		CB7->CB7_STATPA := " "
		CB7->CB7_DTFIMS := dDataBase
		CB7->CB7_HRFIMS := StrTran(Time(),":","")
	EndIf
	//-- Ponto de entrada no final da separacao
	If ExistBlock("ACD166FM")
		ExecBlock("ACD166FM")
	EndIf
	If CB7->CB7_STATUS == "2" .OR. CB7->CB7_STATUS == "9"
	   IF 	UsaCb0("01") 
			CB8->(DbSetOrder(1))
			CB8->(DbGotop())
			If CB8->(DbSeek(xFilial("CB8")+CB7->CB7_ORDSEP))
				CB9->(Dbsetorder(1))
				CB9->(Dbgotop())
				CB9->(Dbseek(xFilial('CB9')+CB7->CB7_ORDSEP))
				while !CB9->(EOF()) .and. CB9->CB9_FILIAL+CB9->CB9_ORDSEP == xfilial('CB9')+CB7->CB7_ORDSEP
					CB0->(Dbsetorder(1))
					CB0->(Dbgotop())
					If CB0->(Dbseek(xFilial('CB0')+CB9->CB9_CODETI))
						Reclock("CB0",.F.)
						CB0->CB0_NFSAI := CB8->CB8_NOTA
						CB0->CB0_SERIES:= CB8->CB8_SERIE
						CB0->(MsUnlock())
					EndIf
					CB9->(Dbskip())
				endDo	
			EndIF
		EndIf		   		
		VTAlert(STR0012,STR0010,.t.,4000)  //"Processo de separacao finalizado"###"Aviso"
	EndIf
Else
	If !lDiverg .AND. ACDGet170() .AND. ;
		VTYesNo(STR0023,STR0014,.T.) //"Ainda existem itens nao separados. Deseja separalos agora?"###"Atencao"
		nSai := 0
	Else
		Reclock("CB7",.f.)
		CB7->CB7_STATUS := "1"  // separando
		CB7->CB7_STATPA := "1"  // Em pausa
		CB7->CB7_DTFIMS := Ctod("  /  /  ")
		CB7->CB7_HRFIMS := "     "
		nSai := 10
	EndIf
EndIf
CB7->(MsUnlock())

If CB7->CB7_ORIGEM == "3"
	SC2->(DbSetOrder(1))
	If SC2->(DbSeek(xFilial("SC2")+CB7->CB7_OP))
		RecLock("SC2",.F.)
		SC2->C2_ORDSEP:= " " // Limpa Ordem de Separacao p/ que possa ser possivel a separacao parcial das mesmas.
		SC2->(MsUnlock())
	EndIf
EndIf

//Se existir divergencia estorna o item do pedido
EstItemPv()
If CB7->CB7_STATUS == "2"
	VTAlert(STR0012,STR0010,.t.,4000)  //"Processo de separacao finalizado"###"Aviso"
EndIf
CBLogExp(cOrdSep)

If	ExistBlock("ACD166FI")
	ExecBlock("ACD166FI",.F.,.F.)
Endif

//Verifica se esta sendo chamado pelo ACDV170 e se existe um avanco
//ou retrocesso forcado pelo operador
If ACDGet170() .AND. A170AvOrRet() .AND. A170SLProc()
	If CB7->CB7_STATUS=="1" //Ainda esta separando
		nSai := 0
	Else
		nSai := A170ChkRet()
	EndIf
EndIf
Return nSai

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ Endereco   ³ Autor ³ ACD                 ³ Data ³ 27/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Rotina de solicitacao do endereco                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Endereco()
Local nTamArmz := 0

If ! Empty(CB7->CB7_PRESEP) // quando for pre-separacao
	cArmazem := CB8->CB8_LOCAL
	cEndereco := Space(15)
	Return .t.
EndIf

nTamArmz :=len(cArmazem)

If CB8->(CB8_LOCAL+CB8_LCALIZ) == cArmazem+cEndereco // quando o endereco ja estiver solicitado
	Return .t.
EndIf
VtClear()
If SuperGetMV("MV_LOCALIZ")<>"S" .or. ! Localiza(CB8->CB8_PROD)
	// quando nao controla o endereco GERAL ou
	// quanto este produto nao tiver controle de endereco
	If VtModelo()=="RF"
		@ 1,0 VTSay STR0024 //"Va para o armazem"
		@ 2,0 VTSay CB8->CB8_LOCAL
		@ 6,0 VTPause STR0025 //"Enter para continuar"
	ElseIf VtModelo()=="MT44"
		@ 0,0 VTSay STR0026+ CB8->CB8_LOCAL //"Va para o armazem "
		@ 1,0 VTPause STR0025 //"Enter para continuar"
	ElseIf VtModelo()=="MT16"
		@ 0,0 VTSay STR0027+ CB8->CB8_LOCAL //"Va p/ o armazem "
		@ 1,0 VTPause STR0025 //"Enter para continuar"
	EndIf
	cArmazem := CB8->CB8_LOCAL
	cEndereco := Space(15)
	Return .t.
Else
	If VtModelo()=="RF"
		@ 1,0 VTSay STR0028 //"Va para o endereco"
		@ 2,0 VTSay CB8->(CB8_LOCAL+"-"+CB8_LCALIZ)
	ElseIf VtModelo()=="MT44"
		@ 0,0 VTSay STR0028+" "+CB8->(CB8_LOCAL+"-"+CB8_LCALIZ) //"Va para o endereco"
	ElseIf VtModelo()=="MT16"
		@ 0,0 VTSay STR0028 //"Va para o endereco"
		@ 1,0 VTSay CB8->(CB8_LOCAL+"-"+CB8_LCALIZ)
		VtClearBuffer()
		VtInkey(0)
		__aOldTela:={STR0028,CB8->(CB8_LOCAL+"-"+CB8_LCALIZ)} //"Va para o endereco"
	EndIf
EndIf

While .t.
	cArmazem  := Space(Tamsx3("B1_LOCPAD")[1])
	cEndereco := Space(15)
	cEtiqEnd  := Space(20)
	If SuperGETMV("MV_CONFEND") # "1"  // nao valida o endereco, somente informa
		If VtModelo()=="RF"
			@ 6,0 VTPause STR0025 //"Enter para continuar"
		ElseIf VtModelo()=="MT44"
			@ 1,0 VTPause STR0025 //"Enter para continuar"
		EndIf
		cArmazem := CB8->CB8_LOCAL
		cEndereco:= CB8->CB8_LCALIZ
	Else
		If VtModelo()=="RF"
			@ 4,0 VTSay STR0030 //"Leia o endereco"
			If UsaCB0("02")
				VtClearBuffer()			
				@ 5,0 VTGet cEtiqEnd pict "@!" valid VldEnd(@cArmazem,@cEndereco,cEtiqEnd)
			Else
				VtClearBuffer()		
				@ 5,0          VTGet cArmazem pict "@!" valid ! Empty(cArmazem)
				@ 5,nTamArmz   VTSay "-"
				@ 5,nTamArmz+1 VTGet cEndereco pict "@!" valid VtLastKey()==5 .or. VldEnd(@cArmazem,@cEndereco,"")
			EndIf
		ElseIf VtModelo()=="MT44"
			@ 1,0 VTSay STR0030 //"Leia o endereco"
			If UsaCB0("02")
				VtClearBuffer()
				@ 1,19 VTGet cEtiqEnd pict "@!" valid VldEnd(@cArmazem,@cEndereco,cEtiqEnd)
			Else
				VtClearBuffer()
				@ 1,19 VTGet cArmazem pict "@!" valid ! Empty(cArmazem)
				@ 1,22 VTSay "-" VTGet cEndereco pict "@!" valid VtLastKey()==5 .or. VldEnd(@cArmazem,@cEndereco,"")
			EndIf
		ElseIf VtModelo()=="MT16"
			VtClear()
			@ 0,0 VTSay STR0030 //"Leia o endereco"
			If UsaCB0("02")
				VtClearBuffer()		
				@ 1,0 VTGet cEtiqEnd pict "@!" valid VldEnd(@cArmazem,@cEndereco,cEtiqEnd)
			Else
				VtClearBuffer()		
				@ 1,0 VTGet cArmazem pict "@!" valid ! Empty(cArmazem)
				@ 1,3 VTSay "-" VTGet cEndereco pict "@!" valid VtLastKey()==5 .or. VldEnd(@cArmazem,@cEndereco,"")
			EndIf
		EndIf
		VTRead
		If VtLastKey() == 27
			//Verifica se esta sendo chamado pelo ACDV170 e se existe um avanco
			//ou retrocesso forcado pelo operador
			If ACDGet170() .AND. A170AvOrRet()
				Return .F.
			EndIf

			If VTYesNo(STR0019,STR0014,.T.) //"Confirma a saida?"###"Atencao"
				Return .f.
			Endif
			Loop
		Endif
	Endif
	Exit
EndDo
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ Tela       ³ Autor ³ ACD                 ³ Data ³ 27/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Somente monta a tela do respectivo produto a separar       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Tela()
Local aTam    := TamSx3("CB8_QTDORI")
Local cUnidade
Local nQtdSep := 0
Local nQtdCX  := 0
Local nQtdPE  := 0
Local aInfo   :={}
static ccodant:=""

VtClear()
// posiconando o produto
SB1->(DbSetOrder(1))
If ! SB1->(DbSeek(xFilial("SB1")+CB8->CB8_PROD))
	VtAlert(STR0031+CB8->CB8_PROD+STR0032) //"Inconsistencia de Base, produto "###" nao encontrado"
	// isto nao deve acontecer
	Return .f.
EndIf
nSaldoCB8 := CB8->(AglutCB8(CB8_ORDSEP,CB8_LOCAL,CB8_LCALIZ,CB8_PROD,CB8_LOTECT,CB8_NUMLOT,CB8_NUMSER))
If GetNewPar("MV_OSEP2UN","0") $ "0 " // verifica se separa utilizando a 1 unidade de media
	nQtdSep := nSaldoCB8
	cUnidade:= If(nQtdSep==1,STR0033,STR0034) //"item "###"itens "
Else                                          // ira separar por volume se possivel
	nQtdCX:= CBQEmb()
	If ExistBlock("CBRQEESP")
		nQtdPE:=ExecBlock("CBRQEESP",,,SB1->B1_COD) // ponto de entrada possibilitando ajustar a quantidade por embalagem
		nQtdCX:=If(ValType(nQtdPE)=="N",nQtdPE,nQtdCX)
	EndIf
	If nSaldoCB8/nQtdCX < 1
		nQtdSep := nSaldoCB8
		cUnidade:= If(nQtdSep==1,STR0033,STR0034) //"item "###"itens "
	Else
		nQtdSep := nSaldoCB8/nQTdCx
		cUnidade:= If(nQtdSep==1,STR0035,STR0036) //"volume "###"volumes "
	EndIf
EndIf     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de Entrada na montagem da tela de separção de expedição.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("A166TELA")
	ExecBlock("A166TELA",.F.,.F.,{nQtdSep,aTam,cUnidade})   
ElseIf VtModelo()=="RF"
	@ 0,0 VTSay Padr(STR0037+Alltrim(Str(nQtdSep,aTam[1],aTam[2]))+" "+cUnidade,20) // //"Separe "
	@ 1,0 VTSay CB8->CB8_PROD
	@ 2,0 VTSay Left(SB1->B1_DESC,20)
	If Rastro(CB8->CB8_PROD,"L")
		@ 3,0 VTSay STR0038+CB8->CB8_LOTECT //"Lote: "
	ElseIf Rastro(CB8->CB8_PROD,"S")
		@ 3,0 VTSay CB8->CB8_LOTECT+"-"+CB8->CB8_NUMLOT
	EndIf
	If !Empty(CB8->CB8_NUMSER)
		@ 4,0 VTSay CB8->CB8_NUMSER
	EndIf
Else
	aAdd(aInfo,{"",""})
	aAdd(aInfo,{STR0039,CB8->CB8_PROD}) //"Produto"
	aAdd(aInfo,{STR0040,SB1->B1_DESC}) //"Descricao"
	aAdd(aInfo,{STR0041,Alltrim(Str(nQtdSep,aTam[1],aTam[2]))+" "+cUnidade}) //"Qtde"
	If Rastro(CB8->CB8_PROD,"L")
		aAdd(aInfo,{STR0042,CB8->CB8_LOTECT}) //"Lote"
	ElseIf Rastro(CB8->CB8_PROD,"S")
		aAdd(aInfo,{STR0042,CB8->CB8_LOTECT}) //"Lote"
		aAdd(aInfo,{STR0043,CB8->CB8_NUMLOT}) //"Sub-Lote"
	EndIf
	If !Empty(CB8->CB8_NUMSER)
		aadd(aInfo,{STR0044,CB8->CB8_NUMSER}) //"Num. Serie"
	EndIf
	If cCodAnt <> CB8->(CB8_PROD+CB8_LOCAL+CB8_LCALIZ+CB8_LOTECT+CB8_NUMLOT+CB8_NUMSER)
		cCodAnt := CB8->(CB8_PROD+CB8_LOCAL+CB8_LCALIZ+CB8_LOTECT+CB8_NUMLOT+CB8_NUMSER)
		VTaBrowse(0,0,VTMaxRow(),VtMaxCol(),{STR0045,""},aInfo,{10,VtMaxCol()},,," ") //"Separe"
	EndIf
	__aOldTela:= aClone(aInfo)
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ AglutCB8   ³ Autor ³ ACD                 ³ Data ³ 27/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao que retorna o valor aglutinado de um produto confor-³±±
±±³          ³ parametros informados.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AglutCB8(cOrdSep,cArm,cEnd,cProd,cLote,cSLote,cNumSer)
Local nRecnoCB8:= CB8->(Recno())
Local nSaldo:=0
CB8->(DbSetOrder(7))
CB8->(DbSeek(xFilial("CB8")+cCodSep+cArm))
While ! CB8->(Eof()) .and. CB8->(CB8_FILIAL+CB8_ORDSEP+CB8_LOCAL==xFilial("CB8")+cCodSep+cArm)
	If ! CB8->(CB8_PROD+CB8_LOTECT+CB8_NUMLOT+CB8_NUMSER) ==cProd+cLote+cSLote+cNumSer
		CB8->(DbSkip())
		Loop
	EndIf
	If Empty(CB7->CB7_PRESEP) .and. CB8->CB8_LCALIZ <> cEnd
		CB8->(DbSkip())
		Loop
	EndIf
	If Empty(CB8->CB8_SALDOS) // ja separado
		CB8->(DbSkip())
		Loop
	EndIf
	nSaldo +=CB8->CB8_SALDOS
	CB8->(DbSkip())
EndDo
CB8->(DbGoto(nRecnoCB8))
Return nSaldo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ EtiProduto ³ Autor ³ ACD                 ³ Data ³ 27/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Leitura da etiqueta                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function EtiProduto()
Local cEtiCB0  := Space(TamSx3("CB0_CODET2")[1])
Local cEtiProd := Space(48)
Local nQtde    := 1
Local uRetQtde := 1		
lEtiProduto := .T.
While .t.
	If __PulaItem
		Exit
	EndIf
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
Ponto de entrada permite que o usuário informe o valor da variável nQtde 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                 
	If ExistBlock("V166NQTDE")
		uRetQtde :=Execblock("V166NQTDE")
			If(ValType(uRetQtde)=="N" .And. uRetQtde > 0)
				nQtde := uRetQtde
			EndIf			
	EndIf
	 	
	If VtModelo()=="RF"
		If UsaCB0("01")
			@ 6,0 VTSay STR0046 //"Leia a etiqueta"
			@ 7,0 VTGet cEtiCB0 pict "@!" Valid VldProduto(cEtiCB0,NIL,NIL)
		Else
			@ 5,0 VTSay STR0047 VtGet nQtde pict cPictQtdExp valid nQtde > 0 when (lForcaQtd .or. VtLastkey()==5) // //"Qtde "
			@ 6,0 VTSay STR0048 //"Leia o produto"
			@ 7,0 VTGet cEtiProd pict "@!" VALID VTLastkey() == 5 .or. VldProduto(NIL,cEtiProd,nQtde)
		EndIf
	Else // para microterminal 44 e 16 teclas
		VtClear()
		If UsaCB0("01")
			@ 0,0 VTSay STR0046 //"Leia a etiqueta"
			@ 1,0 VTGet cEtiCB0 pict "@!" Valid VldProduto(cEtiCB0,NIL,NIL)
		Else
			@ 0,0 VTSay STR0047 VtGet nQtde pict cPictQtdExp valid nQtde > 0 when (lForcaQtd .or. VtLastkey()==5) //"Qtde "
			@ 1,0 VTSay STR0039 VTGet cEtiProd pict "@!" VALID VTLastkey() == 5 .or. VldProduto(NIL,cEtiProd,nQtde) //"Produto"
		EndIf
	EndIf
	VTRead
	// tratamento de ocorrencia pular o item
	If VTLastkey() == 27
		//Verifica se esta sendo chamado pelo ACDV170 e se existe um avanco
		//ou retrocesso forcado pelo operador
		If ACDGet170() .AND. A170AvOrRet()
			Return .F.
		EndIf
		If VTYesNo(STR0019,STR0014,.T.) //"Confirma a saida?"###"Atencao"
			Return .f.
		Else
			Loop
		Endif
	Endif
	Exit
Enddo
lEtiProduto := .F.
Return .t.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ EtiCaixa o ³ Autor ³ ACD                 ³ Data ³ 27/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Leitura da etiqueta da caixa qdo granel                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function EtiCaixa()
Local cEtiqCaixa := Space(TamSx3("CB0_CODET2")[1])

While .t.
	If VtModelo()=="RF"
		@ 6,0 VTSay STR0049 //"Leia a caixa"
		@ 7,0 VtGet cEtiqCaixa pict "@!" Valid VldCaixa(cEtiqCaixa)
	Else // para mt44 e mt16
		VtClear()
		@ 0,0 VTSay STR0049 //"Leia a caixa"
		@ 1,0 VtGet cEtiqCaixa pict "@!" Valid VldCaixa(cEtiqCaixa)
	EndIf
	VTRead
	// tratamento de ocorrencia pular o item
	If VTLastkey() == 27
		//Verifica se esta sendo chamado pelo ACDV170 e se existe um avanco
		//ou retrocesso forcado pelo operador
		If ACDGet170() .AND. A170AvOrRet()
			Return .F.
		EndIf

		If VTYesNo(STR0019,STR0014,.T.) //"Confirma a saida?"###"Atencao"
			Return .f.
		Else
			Loop
		Endif
	Endif
	Exit
Enddo
Return .t.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ EtiAvulsa  ³ Autor ³ ACD                 ³ Data ³ 27/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Leitura da etiqueta avulsa                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function EtiAvulsa()
Local cEtiqAvulsa:= Space(TamSx3("CB0_CODET2")[1])
While .t.
	If VtModelo()=="RF"
		@ 6,0 VTClear to 7,19
		@ 6,0 VTSay STR0050 //"Leia a etiq. avulsa"
		@ 7,0 VtGet cEtiqAvulsa pict "@!" Valid VldEtiqAvulsa(cEtiqAvulsa)
	Else // para mt44 e mt16
		VtClear()
		@ 0,0 VTSay STR0050 //"Leia a etiq. avulsa"
		@ 1,0 VtGet cEtiqAvulsa pict "@!" Valid VldEtiqAvulsa(cEtiqAvulsa)
	EndIf
	VTRead
	// tratamento de ocorrencia pular o item
	If VTLastkey() == 27
		//Verifica se esta sendo chamado pelo ACDV170 e se existe um avanco
		//ou retrocesso forcado pelo operador
		If ACDGet170() .AND. A170AvOrRet()
			Return .F.
		EndIf
		If VTYesNo(STR0019,STR0014,.T.) //"Confirma a saida?"###"Atencao"
			Return .f.
		Else
			Loop
		Endif
	Endif
	Exit
Enddo
Return .t.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GravaCB8 ³ Autor ³ ACD                   ³ Data ³ 28/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Expedicao                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GravaCB8(nQtde,cArm,cEnd,cProd,cLote,cSLote,cLoteNew,cSLoteNew,cNumSer,cCodCB0,cNumSerNew)

Local cEndNew	:= CriaVar("CB8_LCALIZ")
Local cSequen	:= ""	
Local aCB8		:= GetArea("CB8")
Local lACDVCB8 	:= ExistBlock("ACDVCB8")
Local lRet		:= .F.

CB8->(DbSetOrder(7))
CB8->(DbSeek(xFilial("CB8")+cCodSep+cArm))
While !CB8->(Eof()) .and. CB8->(CB8_FILIAL+CB8_ORDSEP+CB8_LOCAL==xFilial("CB8")+cCodSep+cArm)
	
	cEndNew := CB8->CB8_LCALIZ 
	cSequen	:= CB8->CB8_SEQUEN
	
	If lACDVCB8
		lRet := ExecBlock("ACDVCB8",.F.,.F.,{nQtde,cArm,cEnd,cProd,cLote,cSLote,cLoteNew,cSLoteNew,cNumSer,cCodCB0,cNumSerNew})
		If ValType(lRet)=="L" .and. !lRet
			CB8->(DbSkip())
			Loop
 		EndIf
	Endif
	If !CB8->(CB8_PROD+CB8_LOTECT+CB8_NUMLOT+CB8_NUMSER==cProd+cLote+cSLote+cNumSer)
		CB8->(DbSkip())
		Loop
	EndIf
	If !CB8->(CB8_PROD==cProd)
		CB8->(DbSkip())
		Loop
	EndIf
	If Empty(CB7->CB7_PRESEP) .and. CB8->CB8_LCALIZ <> cEnd
		CB8->(DbSkip())
		Loop
	EndIf
	If Empty(CB8->CB8_SALDOS) // ja separado
		CB8->(DbSkip())
		Loop
	EndIf
	If CB7->CB7_ORIGEM == "1" .And. !Empty(CB8->CB8_NUMSER) .And. cNumSerNew # CB8->CB8_NUMSER
		If SuperGetMV("MV_SUBNSER",.F.,'1') $ '2|3'
			VTMSG(STR0126) //"Processando"
			// Faz a troca do numero de serie
			SubNSer(@cLoteNew,@cSLoteNew,@cEndNew,cNumSerNew,@cSequen)
		EndIf
	EndIF
	RecLock("CB8",.F.)
	If nQtde >= CB8->CB8_SALDOS
		GravaCB9(CB8->CB8_SALDOS,cEndNew,cLoteNew,cSLoteNew,cCodCB0,cNumSerNew,cSequen)
		nQtde -= CB8->CB8_SALDOS
		CB8->CB8_SALDOS := 0
		If "01" $ CB7->CB7_TIPEXP .And. !"02" $ CB7->CB7_TIPEXP
			CB8->CB8_SALDOE := 0
		EndIf
	Else
		CB8->CB8_SALDOS -= nQtde
		If "01" $ CB7->CB7_TIPEXP .And. !"02" $ CB7->CB7_TIPEXP
			CB8->CB8_SALDOE -= nQtde
		EndIf
		GravaCB9(nQtde,cEndNew,cLoteNew,cSLoteNew,cCodCB0,cNumSerNew,cSequen)
		nQtde:=0
	EndIf
	
	// Atualiza o item da ordem de separação com os dados do novo numero de série
	If !Empty(CB8->CB8_NUMSER) .And. cNumSerNew # CB8->CB8_NUMSER
		CB8->CB8_LOTECT := cLoteNew
		CB8->CB8_NUMLOT := cSLoteNew	
		CB8->CB8_LCALIZ := cEndNew			
		CB8->CB8_NUMSER := cNumSerNew
		CB8->CB8_SEQUEN := cSequen
	EndIf	
	
	CB8->(MsUnlock())

	If Empty(nQtde)
		Exit
	EndIf
	CB8->(DbSkip())
EndDo
RestArea(aCB8)

Reclock("CB7",.f.)
CB7->CB7_STATUS := "1"  // inicio separacao
CB7->(MsUnLock())
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GravaCB9 ³ Autor ³ ACD                   ³ Data ³ 28/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Expedicao                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GravaCB9(nQtde,cEndNew,cLoteNew,cSLoteNew,cCodCB0,cNumSerNew,cSequen)
Default cCodCB0 := Space(10)

CB9->(DbSetOrder(10))
If !CB9->(DbSeek(xFilial("CB9")+CB8->(CB8_ORDSEP+CB8_ITEM+CB8_PROD+CB8_LOCAL+CB8_LCALIZ+cLoteNew+cSLoteNew+CB8_LOTECT+CB8_NUMLOT+CB8_NUMSER+cVolume+cCodCB0+CB8_PEDIDO)))
	RecLock("CB9",.T.)
	CB9->CB9_FILIAL := xFilial("CB9")
	CB9->CB9_ORDSEP := CB7->CB7_ORDSEP
	CB9->CB9_CODETI := cCodCB0
	CB9->CB9_PROD   := CB8->CB8_PROD
	CB9->CB9_CODSEP := CB7->CB7_CODOPE
	CB9->CB9_ITESEP := CB8->CB8_ITEM
	CB9->CB9_SEQUEN := cSequen
	CB9->CB9_LOCAL  := CB8->CB8_LOCAL
	CB9->CB9_LCALIZ := cEndNew
	CB9->CB9_LOTECT := cLoteNew
	CB9->CB9_NUMLOT := cSLoteNew
	CB9->CB9_NUMSER := cNumSerNew
	CB9->CB9_LOTSUG := CB8->CB8_LOTECT
	CB9->CB9_SLOTSU := CB8->CB8_NUMLOT
	CB9->CB9_NSERSU := CB8->CB8_NUMSER
	CB9->CB9_PEDIDO := CB8->CB8_PEDIDO
	If '01' $ CB7->CB7_TIPEXP .Or. !Empty(cVolume)
		If !('02' $ CB7->CB7_TIPEXP)
			CB9->CB9_VOLUME := cVolume
		Else
			CB9->CB9_SUBVOL := cVolume
		EndIf
	EndIf
Else
	RecLock("CB9",.F.)
EndIf
CB9->CB9_QTESEP += nQtde
CB9->CB9_STATUS := "1"  // separado
CB9->(MsUnlock())

	// Assis 31/07/20 - 16:15
	cQuery:= " Tentara mudar a SC9 do " + xFilial("SC9")+CB8->CB8_PEDIDO+CB8->CB8_ITEM+CB8->CB8_SEQUEN+CB8->CB8_PROD + CRLF  
    _cAreaSC9:= SC9->(GetArea())  
	SC9->(DbSetOrder(1))
	if SC9->(DbSeek(xFilial("SC9")+CB8->CB8_PEDIDO+CB8->CB8_ITEM+CB8->CB8_SEQUEN+CB8->CB8_PROD))
     	cQuery+= "Alterando a  SC9->C9_SPKSER de ("+SC9->C9_SPKSER+") para -> ("+cCodCB0+")" +  CRLF  
		RecLock("SC9",.F.)
		SC9->C9_SPKSER := cCodCB0  // mesmo que grava acima na CB9->CB9_CODETI
		SC9->(MsUnlock())
     	cQuery+= "Ataulizado com  SC9->C9_SPKSER = ("+SC9->C9_SPKSER+") " +  CRLF  
	else
     	cQuery+= "## LEEF - ACD XACDV166 ## Não achou o dbseek na SC9 -> xFilial('SC9')+CB8->CB8_PEDIDO+CB8->CB8_ITEM+CB8->CB8_SEQUEN+CB8->CB8_PROD  ()" + xFilial("SC9")+CB8->CB8_PEDIDO+CB8->CB8_ITEM+CB8->CB8_SEQUEN+CB8->CB8_PROD +")" +  CRLF  
        Conout("## LEEF - ACD XACDV166 ## Não achou o dbseek na SC9 -> xFilial('SC9')+CB8->CB8_PEDIDO+CB8->CB8_ITEM+CB8->CB8_SEQUEN+CB8->CB8_PROD  " + xFilial("SC9")+CB8->CB8_PEDIDO+CB8->CB8_ITEM+CB8->CB8_SEQUEN+CB8->CB8_PROD )	
	endif
    MemoWrite("\ACD_NOVO\XACDV166_"+xFilial("SC9")+CB8->CB8_PEDIDO+CB8->CB8_ITEM+CB8->CB8_SEQUEN+CB8->CB8_PROD+".TXT",cQuery)  	
	SC9->(RestArea(_cAreaSC9))
    // Assis


//permite validar a quantidade separada.
If ExistBlock("ACDGCB9")
	ExecBlock("ACDGCB9",.F.,.F.,{nQtde})
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GrvEstCB9 ³ Autor ³ ACD                   ³ Data ³ 28/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Estorna CB9                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GrvEstCB9(nQtde)
Local nDevQtd := 0
Local cProd	  := CB9->CB9_PROD
Local cArm 	  := CB9->CB9_LOCAL
Local cEnd 	  := CB9->CB9_LCALIZ
Local cLote   := CB9->CB9_LOTECT
Local cSLote  := CB9->CB9_NUMLOT
Local cNumSer := CB9->CB9_NUMSER
Local cVolAux := CB9->CB9_VOLUME

//Permite validar a quantidade no estorno da ordem de separacao.
If ExistBlock("ACDGCB9E")
	ExecBlock("ACDGCB9E",.F.,.F.,{nQtde})
EndIf     

If nQtde <= CB9->CB9_QTESEP
	//Devolve item(s) ja separados para o CB8
	DevItemCB8(nQtde)

	//Atualiza item(s) separados
	RecLock("CB9",.F.)
	CB9->CB9_QTESEP -= nQtde
	If Empty(CB9->CB9_QTESEP)
		CB9->(DbDelete())
	EndIf
	CB9->(MsUnlock())
Else
	CB9->(DbSetOrder(9))
	CB9->(DbSeek(xFilial("CB9")+cCodSep+cProd+cArm))
	While CB9->(! Eof() .and. CB9_FILIAL+CB9_ORDSEP+CB9_PROD+CB9_LOCAL == xFilial("CB9")+cCodSep+cProd+cArm)
		If Empty(CB7->CB7_PRESEP) .AND. CB9->CB9_LCALIZ <> cEnd
			CB9->(DbSkip())
			Loop
		EndIf
		If ! CB9->(CB9_LOTECT+CB9_NUMLOT+CB9_NUMSER+CB9_VOLUME) ==cLote+cSLote+cNumSer+cVolAux
			CB9->(DbSkip())
			Loop
		EndIf
		If Empty(nQtde)
			Exit
		EndIf
		If Empty(CB9->CB9_QTESEP) // ja devolvido
			CB9->(DbSkip())
			Loop
		EndIf

		If nQtde <= CB9->CB9_QTESEP
			nDevQtd := nQtde
			nQtde	  := 0
		Else
			nDevQtd := CB9->CB9_QTESEP
			nQtde   -= nDevQtd
		EndIf

		If !DevItemCB8(nDevQtd)
			VTAlert(STR0051,STR0010,.T.,4000,3) //"Item separado nao localizado!"###"Aviso"
			CB9->(DbSetOrder(12))
			CB9->(DbSeek(xFilial("CB9")+cOrdSep))
			Return
		EndIf

		RecLock("CB9",.F.)
		CB9->CB9_QTESEP -= nDevQtd
		If Empty(CB9->CB9_QTESEP)
			CB9->(DbDelete())
		EndIf
		CB9->(MsUnlock())
	EndDo
EndIf

RecLock("CB7",.F.)
CB7->CB7_STATUS := "1"
CB7->(MsUnlock())
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³DevItemCB8  ³ Autor ³ ACD                 ³ Data ³ 16/02/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Devolve Items separados para o itens a separar CB8         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function DevItemCB8(nQtde)
Local aCB8 := CB8->(GetArea("CB8"))

CB8->(DbSetOrder(4))
If !CB8->(DbSeek(xFilial("CB8")+CB9->(CB9_ORDSEP+CB9_ITESEP+CB9_PROD+CB9_LOCAL+CB9_LCALIZ+CB9_LOTECT+CB9_NUMLOT+CB9_NUMSER)))
	CB8->(RestArea(aCB8))
	Return .F.
EndIf

While CB8->(!Eof() .AND. ;
		CB8_FILIAL+CB8_ORDSEP+CB8_ITEM+CB8_PROD+CB8_LOCAL+CB8_LCALIZ+CB8_LOTECT+CB8_NUMLOT+CB8_NUMSER ==;
		xFilial("CB8")+CB9->(CB9_ORDSEP+CB9_ITESEP+CB9_PROD+CB9_LOCAL+CB9_LCALIZ+CB9_LOTECT+CB9_NUMLOT+CB9_NUMSER))
	If CB8->CB8_PEDIDO # CB9->CB9_PEDIDO
		CB8->(DbSkip())
		Loop
	EndIf

	RecLock("CB8")
	CB8->CB8_SALDOS := CB8->CB8_SALDOS + nQtde
	If "01" $ CB7->CB7_TIPEXP
		CB8->CB8_SALDOE := CB8->CB8_SALDOE + nQtde
	EndIf
	CB8->(MsUnlock())
	CB8->(DbSkip())
EndDo
//Restaura Ambiente
CB8->(RestArea(aCB8))
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Informa    ³ Autor ³ ACD                 ³ Data ³ 31/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Mostra produtos que ja foram lidos                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Informa()
Local aCab,aSize,aSave := VTSAVE()
Local aTemp:={}
Local nTam



If Empty(cOrdSep)
	Return .f.
Endif
VTClear()
If UsaCB0("01")
	aCab  := {STR0039,STR0052,STR0053,STR0054,STR0042,STR0043,STR0018,STR0055,STR0056,STR0057} //"Produto"###"Quantidade"###"Armazem"###"Endereco"###"Lote"###"Sub-Lote"###"Volume"###"Sub-Volume"###"Num.Serie"###"Id Etiqueta"
Else
	aCab  := {STR0039,STR0052,STR0053,STR0054,STR0042,STR0043,STR0018,STR0055,STR0056} //"Produto"###"Quantidade"###"Armazem"###"Endereco"###"Lote"###"Sub-Lote"###"Volume"###"Sub-Volume"###"Num.Serie"
EndIf
nTam := len(aCab[2])
If nTam < len(Transform(0,cPictQtdExp))
	nTam := len(Transform(0,cPictQtdExp))
EndIf
If UsaCB0("01")
	aSize := {15,nTam,7,10,10,8,10,10,20,12}
Else
	aSize := {15,nTam,7,10,10,8,10,10,20}
Endif
CB9->(DbSetOrder(6))
CB9->(DbSeek(xFilial("CB9")+cOrdSep))
While CB9->(! Eof() .and. CB9_FILIAL+CB9_ORDSEP == xFilial("CB9")+cOrdSep)
	If UsaCB0("01")
		aadd(aTemp,{CB9->CB9_PROD,Transform(CB9->CB9_QTESEP,cPictQtdExp),CB9->CB9_LOCAL,CB9->CB9_LCALIZ,CB9->CB9_LOTECT,CB9->CB9_NUMLOT,CB9->CB9_VOLUME,CB9->CB9_SUBVOL,CB9->CB9_NUMSER,CB9->CB9_CODETI})
	Else
		aadd(aTemp,{CB9->CB9_PROD,Transform(CB9->CB9_QTESEP,cPictQtdExp),CB9->CB9_LOCAL,CB9->CB9_LCALIZ,CB9->CB9_LOTECT,CB9->CB9_NUMLOT,CB9->CB9_VOLUME,CB9->CB9_SUBVOL,CB9->CB9_NUMSER})
	Endif
	CB9->(DbSkip())
EndDo

VTaBrowse(,,,VtMaxCol(),aCab,aTemp,aSize)
VtRestore(,,,,aSave)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ Volume   ³ Autor ³ ACD                   ³ Data ³ 31/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Geracao de volume para Embalagem simultanea                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Volume(lForcaEntrada)
Local aTela
Local cVolAnt
Default lForcaEntrada := .t.
// identificar se tem embalagem simultanea
If ! ("01" $ CB7->CB7_TIPEXP) // nao utiliza embalagem simultanea
	Return .t.
EndIf
If ! lForcaEntrada
	Return .t.
EndIf
If CB7->CB7_ORIGEM == "3"
	Return .t.
EndIf
cVolAnt := cVolume
aTela   := VTSave()
VTClear()
cVolume := Space(20)
If VtModelo()=="RF"
	@ 0,0 VTSay STR0058 //"Embalagem"
	@ 1,0 VtSay STR0059 //"Leia o volume:"
	@ 2,0 VtGet cVolume Pict "@!" Valid VldVolume()
	@ 4,0 VtSay STR0060 //"Tecle ENTER para"
	@ 5,0 VtSay STR0061 //"novo volume.    "
Else
	If VtModelo()=="MT44"
		@ 0,0 VTSay STR0062 //"Leia o volume ou ENTER p/ novo volume"
	Else // mt16
		@ 0,0 VTSay STR0063 //"Leia o volume"
	Endif
	@ 1,0 VtGet cVolume Pict "@!" Valid VldVolume()
EndIf
VTRead
VTRestore(,,,,aTela)
cVolume := Padr(cVolume,10)
If VTLastkey() == 27
	cVolume := cVolAnt
	Return .f.
EndIf
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ VldVolume³ Autor ³ Anderson Rodrigues    ³ Data ³ 25/11/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Validacao da Geracao do Volume                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldVolume()
Local cCodEmb := Space(3)
Local cVolImp := Space(10)
Local aRet    := {}
Local aTela   := {}
Local cRet
Local lACD166V1
Private cCodVol	

If ExistBlock("ACD166V1")
	lACD166V1 := ExecBlock("ACD166V1",.F.,.F.)
	lACD166V1 := If(ValType(lACD166V1)=="L",lACD166V1,.T.)
	If !lACD166V1
		VtKeyboard(Chr(20))  // zera o get
		Return .f.
	Endif
Endif

If Empty(cVolume)
	aTela := VTSave()
	VtClear()
	If VtModelo()=="RF"
		@ 1,0 VtSay STR0064 //"Digite o codigo do"
		@ 2,0 VtSay STR0065 //"tipo de embalagem"
		If ExistBlock("ACD170EB")
			cRet := ExecBlock("ACD170EB")
			If ValType(cRet)=="C"
				cCodEmb := cRet
			EndIf
		EndIf
		@ 3,0 VTGet cCodEmb pict "@!"  Valid VldEmb(cCodEmb) F3 "CB3"
		VTRead
	Else
		@ 0,0 VtSay STR0065 //"Tipo de embalagem"
		If ExistBlock("ACD170EB")
			cRet := ExecBlock("ACD170EB")
			If ValType(cRet)=="C"
				cCodEmb := cRet
			EndIf
		EndIf
		@ 1,0 VTGet cCodEmb pict "@!"  Valid VldEmb(cCodEmb) F3 "CB3"
		VTRead
	EndIf
	If VTLastkey() == 27
		VtRestore(,,,,aTela)
		VtKeyboard(Chr(20))  // zera o get
		Return .f.
	EndIf
	VtRestore(,,,,aTela)
	If CB5SetImp(cImp,.t.) .and. ExistBlock("IMG05")
		cCodVol := CB6->(GetSX8Num("CB6","CB6_VOLUME"))
		ConfirmSX8()
		VTAlert(STR0066,STR0010,.T.,2000) //"Imprimindo etiqueta de volume "###"Aviso"
		ExecBlock("IMG05",.F.,.F.,{cCodVol,CB7->CB7_PEDIDO,CB7->CB7_NOTA,CB7->CB7_SERIE})
		MSCBCLOSEPRINTER()
		CB6->(RecLock("CB6",.T.))
		CB6->CB6_FILIAL := xFilial("CB6")
		CB6->CB6_VOLUME := cCodVol
		CB6->CB6_PEDIDO := CB7->CB7_PEDIDO
		CB6->CB6_NOTA   := CB7->CB7_NOTA
		CB6->CB6_SERIE  := CB7->CB7_SERIE
		CB6->CB6_TIPVOL := CB3->CB3_CODEMB
		CB6->CB6_STATUS := "1"   // ABERTO
		CB6->(MsUnlock())
	EndIf
	Return .f.
Else
	If UsaCB0("05")
		aRet:= CBRetEti(cVolume)
		If Empty(aRet)
			VtAlert(STR0067,STR0010,.t.,4000,3) //"Etiqueta invalida"###"Aviso"
			VtKeyboard(Chr(20))  // zera o get
			Return .f.
		EndIf
		cCodVol:= aRet[1]
	Else
		cCodVol:= cVolume
	Endif
	CB6->(DBSetOrder(1))
	If ! CB6->(DbSeek(xFilial("CB6")+cCodVol))
		VtAlert(STR0068,STR0010,.t.,4000,3) //"Codigo de volume nao cadastrado"###"Aviso"
		VtKeyboard(Chr(20))  // zera o get
		Return .f.
	EndIf
	If CB7->CB7_ORIGEM == "1"
		If ! CB6->CB6_PEDIDO == CB7->CB7_PEDIDO
			VtAlert(STR0069+CB6->CB6_PEDIDO,STR0010,.t.,4000,3) //"Volume pertence ao pedido "###"Aviso"
			VtKeyboard(Chr(20))  // zera o get
			Return .f.
		EndIf
	ElseIf CB7->CB7_ORIGEM == "2"
		If ! CB6->(CB6_NOTA+CB6_SERIE) == CB7->(CB7_NOTA+CB7_SERIE)
			VtAlert(STR0070+CB6->(CB6_NOTA+"-"+CB6_SERIE),STR0010,.t.,4000,3) //"Volume pertence a nota "###"Aviso"
			VtKeyboard(Chr(20))  // zera o get
			Return .f.
		EndIf
	EndIf
EndIf
cVolume:= CB6->CB6_VOLUME
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ VldEmb   ³ Autor ³ ACD                   ³ Data ³ 31/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Validacao do Tipo de Embalagem                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldEmb(cEmb)
If Empty(cEmb)
	Return .f.
EndIf
CB3->(DbSetOrder(1))
If ! CB3->(DbSeek(xFilial("CB3")+cEmb))
	VtAlert(STR0071,STR0010,.t.,4000,3) //"Embalagem nao cadastrada"###"Aviso"
	VtKeyboard(Chr(20))  // zera o get
	Return .F.
EndIf
Return .t.


//======================================================================================================
// Funcoes de validacoes de gets
//======================================================================================================

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ VldCodSep³ Autor ³ ACD                   ³ Data ³ 25/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Validacao da Ordem de Separacao                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldCodSep()
Local lRet := .T.

If Empty(cOrdSep)
	VtKeyBoard(chr(23))
	Return .f.
EndIf

CB7->(DbSetOrder(1))
If !CB7->(DbSeek(xFilial("CB7")+cOrdSep))
	VtAlert(STR0072,STR0010,.t.,4000,3) //"Ordem de separacao nao encontrada."###"Aviso"
	VtKeyboard(Chr(20))  // zera o get
	Return .F.
EndIf
If "09*" $ CB7->CB7_TIPEXP
	VtAlert(STR0073,STR0074,.t.,4000,3) //"Ordem de Pre-Separacao "###"Codigo Invalido"
	VtKeyboard(Chr(20))  // zera o get
	Return .F.
EndIf

If CB7->CB7_STATUS == "3"
	VtAlert(STR0075,STR0010,.t.,4000,3) //"Ordem de separacao em processo de embalagem"###"Aviso"
	VtKeyboard(Chr(20))  // zera o get
	Return .F.
EndIf

If CB7->CB7_STATUS == "4"
	VtAlert(STR0076,STR0010,.t.,4000,3) //"Ordem de separacao com embalagem finalizada"###"Aviso"
	VtKeyboard(Chr(20))  // zera o get
	Return .F.
EndIf

If CB7->CB7_STATUS  == "5" .OR.  CB7->CB7_STATUS  == "6"
	VtAlert(STR0077,STR0010,.t.,4000,3) //"Ordem de separacao possui Nota gerada"###"Aviso"
	VtKeyboard(Chr(20))  // zera o get
	Return .F.
EndIf

If CB7->CB7_STATUS  == "7"
	VtAlert(STR0078,STR0010,.t.,4000,3) //"Ordem de separacao possui etiquetas oficiais de volumes"###"Aviso"
	VtKeyboard(Chr(20))  // zera o get
	Return .F.
EndIf

If CB7->CB7_STATUS  == "8"
	VtAlert(STR0079,STR0010,.t.,4000,3) //"Ordem de separacao em processo de embarque"###"Aviso"
	VtKeyboard(Chr(20))  // zera o get
	Return .F.
EndIf

If !(!Empty(CB7->CB7_OP) .Or. CBUltExp(CB7->CB7_TIPEXP) $ "00*01*") .And. CB7->CB7_STATUS == "9"
	VtAlert(STR0080,STR0010,.t.,4000,3) //"Ordem de separacao ja Embarcada"###"Aviso"
	VtKeyboard(Chr(20))  // zera o get
	Return .F.
EndIf

If CB7->CB7_STATPA == "1" .AND. CB7->CB7_CODOPE # cCodOpe  // SE ESTIVER EM SEPARACAO E PAUSADO SE DEVE VERIFICAR SE O OPERADOR E" O MESMO
	VtBeep(3)
	If ! VTYesNo(STR0081+CB7->CB7_CODOPE+STR0082,STR0010,.T.) //"Ordem Separacao iniciada pelo operador "###". Deseja continuar ?"###"Aviso"
		VtKeyboard(Chr(20))  // zera o get
		Return .F.
	EndIf
EndIf

If ExistBlock("ACD166ST")
	lRet := ExecBlock("ACD166ST",.F.,.F.,{cOrdSep})
	lRet := If(ValType(lRet)=="L",lRet,.T.)
EndIf

If lRet .And. !MSCBFSem() //fecha o semaforo, somente um separador por ordem de separacao
	VtAlert(STR0083,STR0010,.t.,4000,3) //"Ordem Separacao ja esta em andamento...!"###"Aviso"
	VtKeyboard(Chr(20))  // zera o get
	Return .F.
EndIf

If lRet .And. ExistBlock("ACD166SP")
	lRet := ExecBlock("ACD166SP",.F.,.F.,{cOrdSep})
	lRet := If(ValType(lRet)=="L",lRet,.T.)
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ VldEnd   ³ Autor ³ ACD                   ³ Data ³ 27/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Validacao do endereco                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
// nOpc = 1 --> Separacao
// nOpc = 2 --> Estorno da Separacao
// nOpc = 3 --> Devolucao da Separacao (Funcao EstEnd())
*/
Static Function VldEnd(cArmazem,cEndereco,cEtiqEnd,nOpc)
Local cChave
Local aRet
Local aCB9
Local nRecCB9
Local lErro := .f.
Default cEndereco :=""
Default cEtiqEnd  :=""
Default nOpc      := 1

If nOpc == 1
	cChave := CB8->(CB8_LOCAL+CB8_LCALIZ)
ElseIf nOpc == 3
	cChave := CB9->(CB9_LOCAL+CB9_LCALIZ)
EndIf

VtClearBuffer()
If Empty(cArmazem+cEndereco+cEtiqEnd)
	If ! UsaCB0("02")
		VTGetSetFocus("cArmazem")
	EndIf
	Return .f.
EndIf
If UsaCB0("02")
	aRet := CBRetEti(cEtiqEnd,"02")
	If Empty(aRet)
		VtAlert(STR0067,STR0010,.t.,4000,3) //"Etiqueta invalida"###"Aviso"
		VtKeyboard(Chr(20))  // zera o get
		Return .f.
	EndIf
	cArmazem  := aRet[2]
	cEndereco := aRet[1]
EndIf

If nOpc==2  //ESTORNO
	aCB9      := GetArea("CB9")
	nRecCB9	 := CB9->(RecNo())
	CB9->(DbSetOrder(12))
	If CB9->(DbSeek(xFilial("CB9")+cOrdSep+cArmazem+cEndereco))
		Return .t.
	EndIf
	lErro := .t.
Else
	If cArmazem+cEndereco <> cChave
		lErro := .t.
	EndIf
EndIf

If lErro
	VtAlert(STR0084,STR0010,.t.,4000,3) //"Endereco invalido"###"Aviso"
	If UsaCB0("02")
		VTClearGet("cEtiqEnd")
	Else
		VTClearGet("cArmazem")
		VTClearGet("cEndereco")
		VTGetSetFocus("cArmazem")
	EndIf
	Return .f.
EndIf

If !CBEndLib(cArmazem,cEndereco) // verifica se o endereco esta liberado ou bloqueado
	VtAlert(STR0085,STR0010,.t.,4000,3) //"Endereco Bloqueado."###"Aviso"
	If UsaCB0("02")
		VTClearGet("cEtiqEnd")
	Else
		VTClearGet("cArmazem")
		VTClearGet("cEndereco")
		VTGetSetFocus("cArmazem")
	EndIf
	Return .f.
EndIf

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³VldProduto³ Autor ³ ACD                   ³ Data ³ 27/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Validacao da etiqueta de produto com ou sem CB0            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldProduto(cEtiCB0,cEtiProd,nQtde)
Local cCodCB0
Local cLote       := Space(10)
Local cSLote      := Space(6)
Local cNumSer	  := Space(20)
Local cV166VLD    := If(UsaCB0("01"),Space(TamSx3("CB0_CODET2")[1]),Space(48))
Local nP          := 0
Local nQtdTot     := 0
Local cEtiqueta
Local aEtiqueta   := {}
Local aItensPallet:= {}
Local lIsPallet   := .T.
Local cMsg        := ""
Local nSaldo      := 0
Local nSaldoLote  := 0
Local aAux        := {}
Local lErrQTD     := .F.
Local lACD166BEmp := .T.
DEFAULT cEtiCB0   := Space(TamSx3("CB0_CODET2")[1])
DEFAULT cEtiProd  := Space(48)
DEFAULT nQtde     := 1

If __PulaItem
	Return .t.
EndIf

If Empty(cEtiCB0+cEtiProd)
	Return .f.
EndIf                   
//-- Permite validacao especifica da etiqueta do produto. 
If ExistBlock("V166VLD")
	cV166VLD :=If(UsaCB0("01"),cEtiCB0,cEtiProd) 
	If ! ExecBlock("V166VLD",,,{cV166VLD,nQtde})
		Return .F.
	EndIf
EndIf       

If UsaCB0("01")
	aItensPallet := CBItPallet(cEtiCB0)
Else 
	aItensPallet := CBItPallet(cEtiProd)
EndIf	
If Len(aItensPallet) == 0
	If UsaCB0("01")
		aItensPallet:={cEtiCB0}
	Else
		aItensPallet:={cEtiProd}
	EndIf
	lIsPallet := .f.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada para configurar se a consulta ao Saldo por Localizacao³
//³ sera ou nao considerado o empenho (SaldoSBF)                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("ACD166BEMP")
	lACD166BEmp := ExecBlock("ACD166BEMP",.F.,.F.)
	lACD166BEmp := (If(ValType(lACD166BEmp) == "L",lACD166BEmp,.T.))
Endif

//validacao
Begin Sequence
	For nP:= 1 to Len(aItensPallet)
		cEtiqueta:= aItensPallet[nP]

		If UsaCB0("01")
			aEtiqueta := CBRetEti(cEtiqueta,"01")
			If Empty(aEtiqueta)
				cMsg := STR0067 //"Etiqueta invalida"
				Break
			EndIf
			cLote  := aEtiqueta[16]
			cSLote := aEtiqueta[17]
			cNumSer:= aEtiqueta[23]
			cCodCB0:= CB0->CB0_CODETI
			If ! lIsPallet
				If ! Empty(CB0->CB0_PALLET)
					cMsg := STR0086 //"Etiqueta invalida, Produto pertence a um Pallet"
					Break
				EndIf
			EndIf
			If CB8->CB8_LOCAL <> aEtiqueta[10] 
				cMsg := STR0127 //"Armazem associado a esta etiqueta esta diferente do item da separacao"
				Break
			EndIf
			If CB8->(CB8_LOCAL+CB8_LCALIZ) <> aEtiqueta[10]+aEtiqueta[9] .and. ! Empty(CB8->CB8_LCALIZ)
				cMsg := STR0087 //"Endereco associado a esta etiqueta esta diferente"
				Break
			EndIf
			If Ascan(aAux,{|x| x[4] == CB0->CB0_CODETI}) > 0
				cMsg := STR0088 //"Etiqueta ja lida"
				Break
			EndIf
			If u_A166VldCB9(aEtiqueta[1], CB0->CB0_CODETI)
				cMsg := STR0088 //"Etiqueta ja lida"
				Break
			EndIf
		Else
			cCodCB0  := Space(10)
			If !CBLoad128(@cEtiqueta)
				cMsg:=""
				Break
			EndIf
			If ! CbRetTipo(cEtiqueta) $ "EAN8OU13-EAN14-EAN128"
				cMsg := STR0067  //"Etiqueta invalida"
				Break
			EndIf
			aEtiqueta := CBRetEtiEan(cEtiqueta)
			If len(aEtiqueta) == 0
				cMsg := STR0067  //"Etiqueta invalida"
				Break
			EndIf
			cLote  := aEtiqueta[3]
		EndIf
		If ExistBlock("ACD170VE")
			aEtiqueta := ExecBlock("ACD170VE",,,aEtiqueta)
			If Empty(aEtiqueta)
				cMsg := ""
				Break
			EndIf
			cProduto:= aEtiqueta[1]
			cLote 	:= aEtiqueta[3]			 
			cNumSer	:= aEtiqueta[5]
		EndIf
		If CB8->CB8_PROD <> aEtiqueta[1]
			cMsg := STR0089 //"Produto diferente"
			Break
		EndIf
		If ! CBProdLib(CB8->CB8_LOCAL,aEtiqueta[1])
			cMsg:=""
			Break
		EndIf
		If nSaldoCB8 < (aEtiqueta[2]*nQtde)
			cMsg := STR0090 //"Quantidade maior que necessario"
			lErrQTD := .t.
			Break
		EndIf
		If !CBRastro(CB8->CB8_PROD,@cLote,@cSLote)
			cMsg:=""
			Break
		EndIf
		If CB7->CB7_ORIGEM == "1" // por pedido
			If CB8->CB8_CFLOTE $ "1| "  // se confronta o lote da ordem de separacao com o lote lido
				If CB8->(CB8_LOTECT+CB8_NUMLOT) <> cLote+cSLote
					cMsg := STR0091 //"Lote invalido"
					Break
				EndIf
			Else
				If ! CB8->(CBExistLot(CB8_PROD,CB8_LOCAL,CB8_LCALIZ,cLote,cSLote))
					cMsg := STR0092 //"Lote nao existe"
					Break
				EndIf
				If cLote+cSLote != CB8->(CB8_LOTECT+CB8_NUMLOT)
					nSaldoLote := SaldoLote(CB8->CB8_PROD,CB8->CB8_LOCAL,cLote,cSLote,,,,dDataBase,,)
					If nSaldoLote < nQtde
						cMsg := STR0129 //"Lote com saldo insuficiente"
						Break
					EndIf
				EndIf
			EndIf
		Else // por NF ou OP
			If  CB8->(CB8_LOTECT+CB8_NUMLOT) <> cLote+cSLote
				cMsg := STR0091 //"Lote invalido"
				Break
			EndIf
		EndIf
		If !UsaCB0("01")
			If CbRetTipo(cEtiqueta)=="EAN128"
				cNumSer := aEtiqueta[5]
			Else
				If ! Empty(CB8->CB8_NUMSER) .AND. ! CBNumSer(@cNumSer,CB8->CB8_NUMSER,aEtiqueta,.F.)
					Break
				EndIf
				If Empty(cNumSer)
					cNumSer := CB8->CB8_NUMSER
				EndIf      
				If !Empty(CB8->CB8_NUMSER)
					// Valida se o numero de serie pertece ao lote informado pelo operador
					SBF->(dbSetOrder(4))
					If SBF->(dbSeek(xFilial("SBF")+(CB8->CB8_PROD+cNumSer)))
						If cLote+cSlote # SBF->(BF_LOTECTL+BF_NUMLOTE)
							cMsg := STR0133// "O número de série não pertence ao lote informado"
							Break
						EndIf
					Else
						cMsg := STR0134 // "O número de série não foi localizado na tabela de saldos"
						Break
					EndIf
				EndIf	  
			EndIf
        EndIf
		If CB7->CB7_ORIGEM # "2" .and. SuperGetMv("MV_ESTNEG") =="N"
			If Localiza(CB8->CB8_PROD)
				nSaldo := SaldoSBF(CB8->CB8_LOCAL,cEndereco,CB8->CB8_PROD,cNumSer,cLote,cSLote,lACD166BEmp)
			Else
				SB2->(DbSetOrder(1))
				SB2->(DbSeek(xFilial("SB2")+CB8->CB8_PROD+CB8->CB8_LOCAL))
				nSaldo := SaldoSB2()
			EndIf
			If aEtiqueta[2]*nQtde > nSaldo+CB8->CB8_SALDOS
				cMsg := STR0093  //"Saldo em estoque insuficiente"
				lErrQTD := .t.
				Break
			EndIf
		EndIf
		aAdd(aAux,{aEtiqueta[2]*nQtde,cLote,cSLote,cNumSer,cCodCB0})
		nQtdTot+=aEtiqueta[2]*nQtde
	Next nP
	If nQtdTot > nSaldoCB8
		cMsg := STR0094 //"Pallet excede a quantidade a separar"
		lErrQTD := .t.
		Break
	EndIf
	For nP:= 1 to Len(aAux)
		CB8->(GravaCB8(aAux[nP,1],CB8_LOCAL,CB8_LCALIZ,CB8_PROD,CB8_LOTECT,CB8_NUMLOT,aAux[nP,2],aAux[nP,3],CB8_NUMSER,aAux[nP,5],aAux[nP,4]))
	Next nP
	aAux := {}

Recover
	If ! Empty(cMsg)
		VtAlert(cMsg,STR0010,.t.,4000,4) //"Aviso"
	EndIf
	VtClearGet("cEtiProd")
	VtGetSetFocus("cEtiProd")
	If !UsaCB0("01") .and. lForcaQtd .and. lErrQTD
		VtGetSetFocus("nQtde")
	EndIf
	Return .f.
End Sequence


Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ VldCaixa ³ Autor ³ ACD                   ³ Data ³ 27/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Rotina de validacao da leitura da etiq da caixa "granel"   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldCaixa(cEtiqCaixa,lEstEnd)
Local aRet
Default lEstEnd := .F.

If Empty(cEtiqCaixa)
	Return .f.
EndIf
aRet := CBRetEti(cEtiqCaixa,"01")
If Empty(aRet)
	VtAlert(STR0067,STR0010,.t.,4000,3) //"Etiqueta invalida"###"Aviso"
	VtKeyboard(Chr(20))  // zera o get
	Return .F.
EndIf
If ! Empty(aRet[2])
	VtAlert(STR0067,STR0010,.t.,4000,3) //"Etiqueta invalida"###"Aviso"
	VtKeyboard(Chr(20))  // zera o get
	Return .f.
EndIf

If lEstEnd
	If !(CB9->CB9_PROD == aRet[1])
		VtAlert(STR0095,STR0010,.t.,4000,3) //"Etiqueta de produto diferente"###"Aviso"
		VtKeyboard(Chr(20))  // zera o get
		Return .F.
	EndIf
	Return .T.
EndIf

If ! CBProdLib(CB8->CB8_LOCAL,CB8->CB8_PROD)
	VTKeyBoard(chr(20))
	Return .f.
Endif
If CB8->CB8_PROD <> aRet[1]
	VtAlert(STR0095,STR0010,.t.,4000,3) //"Etiqueta de produto diferente"###"Aviso"
	VtKeyboard(Chr(20))  // zera o get
	Return .f.
EndIf
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡ao    ³VldEtiqAvulsa³ Autor ³ ACD                   ³ Data ³ 27/01/05 ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡ao ³ Rotina de registro da etiqueta avulsa  qdo "granel"           ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³ Uso      ³ SIGAACD                                                       ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function VldEtiqAvulsa(cEtiqAvulsa,lEstEnd)
Local nQE
Local aEtiqueta:= {}
Local cLote    := CB0->CB0_LOTECT
Local cSLote   := CB0->CB0_NUMLOT
Local nRecnoCb0:= CB0->(Recno())
Default lEstEnd:= .F.

If Empty(cEtiqAvulsa)
	Return .f.
EndIf

aEtiqueta:= CBRetEti(cEtiqAvulsa,"01")

If lEstEnd //somente eh executado ao desfazer a separacao
	If Empty(aEtiqueta)
		VtAlert(STR0067,STR0010,.t.,4000,3) //"Etiqueta invalida"###"Aviso"
		VtKeyboard(Chr(20))  // zera o get
		Return .f.
	EndIf
	nQtdLida := aEtiqueta[2]
	Return .t.
EndIf

If Len(aEtiqueta) > 0
	VtAlert(STR0067,STR0010,.t.,4000,3) //"Etiqueta invalida"###"Aviso"
	VtKeyboard(Chr(20))  // zera o get
	CB0->(DbGoto(nRecnoCb0))
	Return .f.
EndIf
nQE  :=CBQtdEmb(CB8->CB8_PROD)
If Empty(nQE)
	VtAlert(STR0096,STR0010,.t.,4000,3) //"Quantidade invalida"###"Aviso"
	VtKeyboard(Chr(20))  // zera o get
	CB0->(DbGoto(nRecnoCb0))
	Return .F.
EndIf
If nQE > nSaldoCB8
	VtAlert(STR0097,STR0010,.t.,4000,3) //"Quantidade maior que solicitado"###"Aviso"
	VtKeyboard(Chr(20))  // zera o get
	CB0->(DbGoto(nRecnoCb0))
	Return .f.
EndIf
If ! CBRastro(CB8->CB8_PROD,@cLote,@cSLote)
	VTKeyBoard(chr(20))
	CB0->(DbGoto(nRecnoCb0))
	Return .f.
EndIf
CB8->(CBGrvEti("01",{SB1->B1_COD,nQE,cCodSep,,,,,,CB8_LCALIZ,CB8_LOCAL,,,,,,cLote,cSLote,,,CB8_LOCAL,,,CB8_NUMSER,},Padr(cEtiqAvulsa,10)))
If ! VldProduto(CB0->CB0_CODETI)
	RecLock("CB0",.f.)
	CB0->(DbDelete())
	CB0->(MSUnlock())
	CB0->(DbGoto(nRecnoCb0))
	Return .f.
EndIf
Return .t.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ PulaItem ³ Autor ³ ACD                   ³ Data ³ 18/02/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Pula Item gravando o codigo de ocorrencia.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PulaItem()
Local aRec, cOcoSep
Local i, j
Local cChave  := CB8->(CB8_LOCAL+CB8_LCALIZ+CB8_PROD+CB8_LOTECT+CB8_NUMLOT+CB8_NUMSER)
Local nRecCB8 := CB8->(RecNo())
Local aSvTela := {}

aSvTela := VtSave()
cOcoSep := CB8->CB8_OCOSEP
CB4->(DbSetOrder(1))
CB4->(DbSeek(xFilial("CB4")+cOcoSep))
VTClear
If VTModelo()=="RF"
	@ 2,0 VTSay STR0098 //"Informe o codigo"
	@ 3,0 VTSay STR0099 //"da divergencia:"
	@ 4,0 VtGet cOcoSep pict "@!" Valid VldOcoSep(cOcoSep,cChave) F3 "CB4"
ElseIf VTModelo()=="MT44"
	@ 0,0 VTSay STR0100 //"Informe o codigo da divergencia:"
	@ 1,0 VtGet cOcoSep pict "@!" Valid VldOcoSep(cOcoSep,cChave) F3 "CB4"
ElseIf VTModelo()=="MT16"
	@ 0,0 VTSay STR0101 //"Divergencia:"
	@ 1,0 VtGet cOcoSep pict "@!" Valid VldOcoSep(cOcoSep,cChave) F3 "CB4"
EndIf
VtRead()
VtRestore(,,,,aSvTela)
CB8->(DbGoto(nRecCB8))
__PulaItem := .F.
If VtLastKey() == 27
	Return .t.
EndIf

CB8->(DbSeek(xFilial("CB8")+cOrdSep+cChave))
While CB8->(!Eof() .AND. ;
		CB8_FILIAL+CB8_ORDSEP+CB8_LOCAL+CB8_LCALIZ+CB8_PROD+CB8_LOTECT+CB8_NUMLOT+CB8_NUMSER==;
		xFilial("CB8")+cOrdSep+cChave)
	RecLock("CB8",.F.)
	CB8->CB8_OCOSEP := cOcoSep
	CB8->(MsUnlock())
	CB8->(DbSkip())
EndDo

If CB7->CB7_DIVERG # "1"   // marca divergencia na ORDEM DE SEPARACAO para que esta seja arrumada
	CB7->(RecLock("CB7"))
	CB7->CB7_DIVERG := "1"  // sim
	CB7->(MsUnlock())
EndIf
__PulaItem := .T.
VtKeyboard(CHR(13))
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ VldOcoSep³ Autor ³ ACD                   ³ Data ³ 18/02/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Validacao do codigo de ocorrencia da separacao             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldOcoSep(cOcoSep,cChave)

If Empty(cOcoSep)
	VtKeyBoard(chr(23))
EndIf

CB4->(DBSetOrder(1))
If !CB4->(DbSeek(xFilial("CB4")+cOcoSep))
	VtAlert(STR0102,STR0010,.t.,4000,3) //"Ocorrencia nao cadastrada"###"Aviso"
	VtKeyboard(Chr(20))  // zera o get
	Return .F.
EndIf

If AllTrim(cOcoSep) == cDivItemPv
	Return .T.
EndIf

If !CB8->(DbSeek(xFilial("CB8")+cOrdSep+cChave))
	VtAlert(STR0103,STR0010,.t.,4000,3) //"Item nao localizado"###"Aviso"
	VtKeyboard(Chr(20))  // zera o get
	Return .F.
EndIf

While CB8->(!Eof() .AND. ;
		CB8_FILIAL+CB8_ORDSEP+CB8_LOCAL+CB8_LCALIZ+CB8_PROD+CB8_LOTECT+CB8_NUMLOT+CB8_NUMSER==;
		xFilial("CB8")+cOrdSep+cChave)
	If CB8->(CB8_QTDORI<>CB8_SALDOS)
		VtAlert(STR0104,STR0010,.t.,4000,3) //"Esta ocorrencia exige o estorno dos itens lidos deste produto!"###"Aviso"
		VtKeyboard(Chr(20))  // zera o get
		Return .F.
	EndIf
	CB8->(DbSkip())
EndDo
Return .t.

Static Function UltTela()
Local aTela:= VTSave()
If Len(__aOldTela) ==0
	Return
EndIf
VtClear()
If ValType(__aOldTela[1])=="C"
	VTaChoice(,,,,__aOldTela)   //ultima tela da funcao endereco
Else
	VTaBrowse(,,,,{STR0045,""},__aOldTela,{10,VtMaxCol()},,," ") // ultima tela da funcao tela() //"Separe"
EndIf

VtRestore(,,,,aTela)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ Estorna  ³ Autor ³ ACD                   ³ Data ³ 14/02/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Faz a devolucao do que foi separado                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Estorna()
Local cKey24  := VTDescKey(24)
Local bkey24  := VTSetKey(24)
Local nQtdSep := 0
Local nQtdCX  := 0
Local nQtdPE  := 0
Local cUnidade:=""
Local nRecCB8 := CB8->(RecNo())
Local aTela   := VTSave()
Local aTam    := TamSx3("CB8_QTDORI")
Local lRet    := .f.

If Empty(cOrdSep)
	Return .f.
Endif

VTSetKey(24,nil)

If !ExistCB9Sp(cOrdSep)
	VTAlert(STR0105,STR0010,.T.,4000,3) //"Nao existe itens  a serem Estornados"###"Aviso"
Else
	If UsaCB0("01")
		VtClear()
		If VtModelo()=="RF"
			@ 0,0 VTSAY STR0106 //"Estorno"
			@ 1,0 VTSay STR0002 //"Selecione:"
			nOpc:=VTaChoice(3,0,4,VTMaxCol(),{STR0107,STR0108}) //"Por Produto"###"Por Endereco"
		Else
			@ 0,0 VTSAY STR0109 //"Estorno selecione:"
			nOpc:=VTaChoice(1,0,1,VTMaxCol(),{STR0107,STR0108}) //"Por Produto"###"Por Endereco"
		EndIf
		VtClearBuffer()
		If nOpc == 1
			lRet:= EstProd()
		ElseIf nOpc == 2
			lRet:= EstEnd()
		EndIf
	Else
		lRet:= EstEnd()
	Endif
Endif
VTkeyBoard(chr(13))
lBack := .t.
VTRestore(,,,,aTela)
If lEtiProduto
	//Atualizacao de valores
	CB8->(DbGoto(nRecCB8))

	nSaldoCB8 := CB8->(AglutCB8(CB8_ORDSEP,CB8_LOCAL,CB8_LCALIZ,CB8_PROD,CB8_LOTECT,CB8_NUMLOT,CB8_NUMSER))
	If GetNewPar("MV_OSEP2UN","0") $ "0 " // verifica se separa utilizando a 1 unidade de media
		nQtdSep := nSaldoCB8
		cUnidade:= If(nQtdSep==1,STR0033,STR0034) //"item "###"itens "
	Else                                          // ira separar por volume se possivel
		nQtdCX:= CBQEmb()
		If ExistBlock("CBRQEESP")
			nQtdPE:=ExecBlock("CBRQEESP",,,SB1->B1_COD) // ponto de entrada possibilitando ajustar a quantidade por embalagem
			nQtdCX:=If(ValType(nQtdPE)=="N",nQtdPE,nQtdCX)
		EndIf
		If nSaldoCB8/nQtdCX < 1
			nQtdSep := nSaldoCB8
			cUnidade:= If(nQtdSep==1,STR0033,STR0034) //"item "###"itens "
		Else
			nQtdSep := nSaldoCB8/nQTdCx
			cUnidade:= If(nQtdSep==1,STR0035,STR0036) //"volume "###"volumes "
		EndIf
	EndIf
	If VTModelo()=="RF"
		@ 0,0 VTSay Padr(STR0037+Alltrim(Str(nQtdSep,aTam[1],aTam[2]))+" "+cUnidade,20) // //"Separe "
	Else
		If Len(__aOldTela	) >= 4
			__aOldTela[4,2]:= Alltrim(Str(nQtdSep,aTam[1],aTam[2]))+" "+cUnidade
		EndIf
	EndIf
EndIf
VTSetKey(24,bkey24,ckey24)
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ EstEnd   ³ Autor ³ ACD                   ³ Data ³ 14/02/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Estorno da Separacao da Expedicao                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD  UTILIZADO PARA CODIGO INTERNO E NATURAL           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function EstEnd()
Local aTela
Local cEtiqEnd   := Space(20)
Local cArmazem   := Space(Tamsx3("B1_LOCPAD")[1])
Local cEndereco  := Space(15)
Local cProduto   := Space(48)
Local cIdVol     := Space(10)
Local cSubVolume := Space(10)
Local nQtde      := 1
Local nOpc       := 1
Local cKey21
Local bKey21

Private cLoteNew := Space(10)
Private cSLoteNew:= Space(6)

If SuperGetMv("MV_LOCALIZ")=="S"
	VtClear()
	If VtModelo()=="RF"
		@ 0,0 VTSAY STR0106 //"Estorno"
		@ 1,0 VTSay STR0002 //"Selecione:"
		nOpc:=VTaChoice(3,0,4,VTMaxCol(),{STR0107,STR0108}) //"Por Produto"###"Por Endereco"
	Else
		@ 0,0 VTSAY STR0109 //"Estorno selecione:"
		nOpc:=VTaChoice(1,0,1,VTMaxCol(),{STR0107,STR0108}) //"Por Produto"###"Por Endereco"
	EndIf
EndIf
cVolume := Space(10)
aTela := VTSave()
VTClear()
@ 0,0 VtSay Padc(STR0110,VTMaxCol()) //"Estorno da leitura"

If SuperGetMv("MV_LOCALIZ")=="S" .and. nOpc == 2 .and. Empty(CB7->CB7_PRESEP)
	If VTModelo()=="RF"
		@ 1,0 VTSay STR0030 //"Leia o endereco"
		If UsaCB0("02")
			@ 2,0 VTGet cEtiqEnd pict "@!" valid VldEnd(@cArmazem,@cEndereco,cEtiqEnd,2)
		Else
			@ 2,0 VTGet cArmazem pict "@!" valid VtLastKey()==5 .or. !Empty(cArmazem)
			@ 2,3 VTSay "-" VTGet cEndereco pict "@!" valid VtLastKey()==5 .or. VldEnd(@cArmazem,@cEndereco,NIL,2)
		EndIf
	Else
		@ 1,0 VTSay STR0054 //"Endereco"
		If UsaCB0("02")
			@ 1,10 VTGet cEtiqEnd pict "@!" valid VldEnd(@cArmazem,@cEndereco,cEtiqEnd,2)
		Else
			@ 1,10 VTGet cArmazem pict "@!" valid VtLastKey()==5 .or. !Empty(cArmazem)
			@ 1,13 VTSay "-" VTGet cEndereco pict "@!" valid VtLastKey()==5 .or. VldEnd(@cArmazem,@cEndereco,NIL,2)
		EndIf
		VtRead
		If VtLastKey() == 27
			VTRestore(,,,,aTela)
			Return .f.
		EndIf
	EndIf
Else
	If VTModelo()=="RF"
		@ 1,0 VTSay STR0111 //"Leia o Armazem"
		@ 2,0 VTGet cArmazem pict "@!" valid VtLastKey()==5 .or. (!Empty(cArmazem) .AND. VldEnd(@cArmazem,NIL,NIL,2))
	Else
		@ 1,0 VTSay STR0053 VTGet cArmazem pict "@!" valid VtLastKey()==5 .or. (!Empty(cArmazem) .AND. VldEnd(@cArmazem,NIL,NIL,2)) //"Armazem"
		VtRead
		If VtLastKey() == 27
			VTRestore(,,,,aTela)
			Return .f.
		Endif
	EndIf
EndIf
If "01" $ CB7->CB7_TIPEXP
	If VTModelo()=="RF"
		@ 3,0 VTSay STR0063 //"Leia o volume"
		@ 4,0 VTGet cIdVol pict "@!" Valid VldVolEst(cIdVol,@cVolume)
	Else
		@ 1,0 Vtclear to 1,VtMaxCol()
		@ 1,0 VTSay STR0018 VTGet cIdVol pict "@!" Valid VldVolEst(cIdVol,@cVolume) //"Volume"
		VtRead
		If VtLastKey() == 27
			VTRestore(,,,,aTela)
			Return .f.
		Endif
	EndIf
EndIf
cProduto   := Space(48)

cKey21  := VTDescKey(21)
bKey21  := VTSetKey(21)

If VtModelo() =="RF"
	If ! UsaCB0("01")
		@ 5,0 VTSay STR0047 VtGet nQtde pict cPictQtdExp valid nQtde > 0 when VtLastkey()==5 //"Qtde "
	EndIf
	@ 6,0 VTSay STR0048 //"Leia o produto"
	@ 7,0 VTGet cProduto pict "@!" VALID VTLastkey() == 5 .or. VldEstEnd(cProduto,@nQtde,cArmazem,cEndereco,cVolume)
Else
	VTClear()
	If ! UsaCB0("01")
		If VtModelo() =="MT44"
			@ 0,0 VTSay STR0112 VtGet nQtde pict cPictQtdExp valid nQtde > 0 when VtLastkey()==5 //"Estorno Qtde "
		Else // mt 16
			@ 0,0 VTSay STR0113 VtGet nQtde pict cPictQtdExp valid nQtde > 0 when VtLastkey()==5 //"Est.Qtde "
		EndIf
	Else
		@ 0,0 VTSay STR0106 //"Estorno"
	EndIf
	@ 1,0 VTSay STR0039 VTGet cProduto pict "@!" VALID VTLastkey() == 5 .or. VldEstEnd(cProduto,@nQtde,cArmazem,cEndereco,cVolume) //"Produto"
EndIf
VTRead
VTSetKey(21,bKey21,cKey21)
If VtLastKey() == 27
	VTRestore(,,,,aTela)
	Return .f.
Endif
VTRestore(,,,,aTela)
Return .t.



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ VldVolEst³ Autor ³ Anderson Rodrigues    ³ Data ³ 26/11/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Validacao do Volume no estorno do mesmo                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldVolEst(cIDVolume,cVolumeAux)
Local aRet := CBRetEti(cIDVolume,"05")
Local cVolume
If VtLastkey()== 05
	Return .t.
EndIf
If Empty(cIDVolume)
	Return .f.
EndIf

If UsaCB0("05")
	aRet := CBRetEti(cIDVolume,"05")
	If Empty(aRet)
		VtAlert(STR0114,STR0010,.t.,4000,3) //"Etiqueta de volume invalida"###"Aviso"
		VtKeyboard(Chr(20))  // zera o get
		Return .f.
	EndIf
	cVolume := aRet[1]
Else
	cVolume := 	cIDVolume
EndIf

CB6->(DBSetOrder(1))
If ! CB6->(DbSeek(xFilial("CB6")+cVolume))
	VtAlert(STR0068,STR0010,.t.,4000,3) //"Codigo de volume nao cadastrado"###"Aviso"
	VtKeyboard(Chr(20))  // zera o get
	Return .f.
EndIf
CB9->(DBSetOrder(2))
If ! CB9->(DbSeek(xFilial("CB9")+cOrdSep+cVolume))
	VtAlert(STR0115,STR0010,.t.,4000,3) //"Volume pertence a outra ordem de separacao"###"Aviso"
	VtKeyboard(Chr(20))  // zera o get
	Return .f.
EndIf
cVolumeAux := cVolume
Return .t.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³VldEstEnd ³ Autor ³ ACD                   ³ Data ³ 03/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Expedicao                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAACD                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldEstEnd(cEProduto,nQtde,cArmazem,cEndereco,cVolume)
Local cTipo
Local aEtiqueta,aRet
Local cLote := Space(10)
Local cSLote:= Space(6)
Local cNumSer:=Space(20)
Local nQE:=0
Local nP
Local cProduto
Local nTQtde      := 0
Local aItensPallet:= {}
Local lIsPallet   := .T.
Local lExistCB8	:= .F.
Local lTemSerie   := .t.
Local nQtdCB9	   := 0
Local nRecnoCB9   :=0
Local aCB9Recno   := {}
Private nQtdLida  := 0

If Empty(cEProduto)
	Return .F.
EndIf

If !CBLoad128(@cEProduto)
	VtKeyboard(Chr(20))  // zera o get
	Return .F.
EndIf
//--Permite validação especifica no estorno da ordem de separação.                         
If ExistBlock("V166VLDE")
	If ! ExecBlock("V166VLDE",,,{cEProduto})
		Return .F.
	EndIf
EndIf
                         
aItensPallet := CBItPallet(cEProduto)
If Empty(aItensPallet)
	aItensPallet:={cEProduto}
	lIsPallet := .f.
EndIf

DbSelectArea("CB8")
CB8->(DbSetOrder(7))
aCB9Recno :={}
For nP:= 1 to Len(aItensPallet)
	cTipo := CbRetTipo(aItensPallet[nP])
	If cTipo == "01"
		cEtiqueta:= aItensPallet[nP]
		aEtiqueta:= CBRetEti(cEtiqueta,"01")
		If Empty(aEtiqueta)
			VtAlert(STR0067,STR0010,.t.,4000,3) //"Etiqueta invalida"###"Aviso"
			VtKeyboard(Chr(20))  // zera o get
			Return .f.
		EndIf
		If ! lIsPallet
			If ! Empty(CB0->CB0_PALLET)
				VTALERT(STR0086,STR0010,.T.,4000,3) //"Etiqueta invalida, Produto pertence a um Pallet"###"Aviso"
				VtKeyboard(Chr(20))  // zera o get
				Return .f.
			EndIf
		EndIf
		If (cArmazem+cEndereco) # aEtiqueta[10]+aEtiqueta[9]
			VtAlert(STR0116,STR0010,.t.,4000,3) //"Endereco diferente"###"Aviso"
			VtKeyboard(Chr(20))  // zera o get
			Return .F.
		EndIf
		CB9->(DbSetorder(1))
		If ! CB9->(DbSeek(xFilial("CB9")+cOrdSep+Left(aItensPallet[nP],10))) //
			VtAlert(STR0117,STR0010,.t.,4000,3) //"Produto nao separado"###"Aviso"
			VtKeyboard(Chr(20))  // zera o get
			Return .F.
		EndIf
	ElseIf cTipo $ "EAN8OU13-EAN14-EAN128"
		aRet := CBRetEtiEan(aItensPallet[nP])
		If Empty(aRet)
			VtAlert(STR0067,STR0010,.t.,4000,3) //"Etiqueta invalida"###"Aviso"
			VtKeyboard(Chr(20))  // zera o get
			Return .F.
		EndIf
		cProduto := aRet[1]
		If cTipo $ "EAN8OU13"	
			nQE  :=aRet[2] * nQtde
		Else
			nQE  :=aRet[2] * CBQtdEmb(aItensPallet[nP])*nQtde
		EndIf	
		If Empty(nQE)
			VtAlert(STR0096,STR0010,.t.,4000,3) //"Quantidade invalida"###"Aviso"
			VtKeyboard(Chr(20))  // zera o get
			Return .F.
		EndIf
		cLote := aRet[3]
		If ! CBRastro(aRet[1],@cLote,@cSLote)
			VTKeyBoard(chr(20))
			Return .f.
		EndIf
		If ! Empty(aRet[5])
			cNumSer := aRet[5]
		Else
			// pedir  o numero de serie se tiver
			// descobrir se o produto tem numero de serie
			lTemSerie := .f.
			CB8->(DbSetOrder(7))
			CB8->(DbSeek(xFilial("CB8")+cOrdSep+cArmazem))
			While CB8->(!Eof() .AND. CB8_FILIAL+CB8_ORDSEP+CB8_LOCAL== xFilial("CB8")+cOrdSep+cArmazem)
				// no cb8 não tem volume portanto nao sendo necessario analisar o volume
				If ! CB8->(CB8_PROD+CB8_LOTECT+CB8_NUMLOT)==cProduto+cLote+cSLote
					CB8->(DbSkip())
					Loop
				EndIf
				If ! Empty(CB8->CB8_NUMSER)
					lTemSerie := .t.
					Exit
				EndIf
				CB8->(DbSkip())
			EndDo
			If lTemSerie
				If ! CBNumSer(@cNumSer,,,.T.)
					VTKeyBoard(chr(20))
					Return .f.
				EndIf
			EndIf
		EndIf

		If ExistBlock("ACD166EST")
			aRet := ExecBlock("ACD166EST",.F.,.F.,{aRet,cArmazem,cEndereco})
			If Empty(aRet) .Or. ValType(aRet)<> "A"
				VTKeyBoard(chr(20))
				Return .f.
			EndIf           
			cProduto:= aRet[1]
			cLote 	:= aRet[3]			 
			cNumSer	:= aRet[5]
		EndIf

		If Empty(CB7->CB7_PRESEP) // convencional
			//Verifica se existe no CB8 se existem itens quantidades separadas para o produto informado
			CB8->(DbSetOrder(7))
			CB8->(DbSeek(xFilial("CB8")+cOrdSep+cArmazem+cEndereco+cProduto+cLote+cSLote+cNumSer))
			While CB8->(!Eof() .AND. CB8_FILIAL+CB8_ORDSEP+CB8_LOCAL+CB8_LCALIZ+CB8_PROD+CB8_LOTECT+CB8_NUMLOT+CB8_NUMSER== ;
					xFilial("CB8")+cOrdSep+cArmazem+cEndereco+cProduto+cLote+cSLote+cNumSer)
				If CB8->(CB8_QTDORI > CB8_SALDOS)
					lExistCB8 := .t.
					Exit
				EndIf
				CB8->(DbSkip())
			EndDo
			If !lExistCB8
				VtAlert(STR0118,STR0010,.t.,4000,3) //"Item nao encontrado"###"Aviso"
				VtKeyboard(Chr(20))  // zera o get
				Return .F.
			EndIf

			cLoteNew  := cLote
			cSLoteNew := cSLote

			nTQtde := 0
			CB9->(DbSetorder(10))
			If ! CB9->(DBSeek(xFilial("CB9")+cOrdSep+CB8->CB8_ITEM+cProduto+cArmazem+cEndereco+cLoteNew+cSLoteNew+cNumSer+CB8->CB8_LOTECT+CB8->CB8_NUMLOT+cVolume))
				VtAlert(STR0119,STR0010,.t.,4000,3) //"Volume ou etiqueta invalida"###"Aviso"
				VtKeyboard(Chr(20))  // zera o get
				Return .f.
			EndIf
			If nQE > CB9->CB9_QTESEP
				VtAlert(STR0120,STR0010,.t.,4000,3) //"Quantidade informada maior do que separada"###"Aviso"
				VtKeyboard(Chr(20))  // zera o get
				Return .F.
			EndIf
		Else // quando a origem for uma pre-separacao
			//Verifica se existe no CB8 se existem itens quantidades separadas para o produto informado
			CB8->(DbSetOrder(7))
			CB8->(DbSeek(xFilial("CB8")+cOrdSep+cArmazem))
			While CB8->(!Eof() .AND. CB8_FILIAL+CB8_ORDSEP+CB8_LOCAL== xFilial("CB8")+cOrdSep+cArmazem)
				// no cb8 não tem volume portanto nao sendo necessario analisar o volume
				If ! CB8->(CB8_PROD+CB8_LOTECT+CB8_NUMLOT+CB8_NUMSER)==cProduto+cLote+cSLote+cNumSer
					CB8->(DbSkip())
					Loop
				EndIf
				If CB8->(CB8_QTDORI > CB8_SALDOS)
					lExistCB8 := .t.
					Exit
				EndIf
				CB8->(DbSkip())
			EndDo
			If !lExistCB8
				VtAlert(STR0118,STR0010,.t.,4000,3) //"Item nao encontrado"###"Aviso"
				VtKeyboard(Chr(20))  // zera o get
				Return .F.
			EndIf
			cLoteNew  := cLote
			cSLoteNew := cSLote

			nTQtde := 0
			CB9->(DbSetorder(10))
			If ! CB9->(DbSeek(xFilial("CB9")+cOrdSep))
				VtAlert(STR0119,STR0010,.t.,4000,3) //"Volume ou etiqueta invalida"###"Aviso"
				VtKeyboard(Chr(20))  // zera o get
				Return .f.
			EndIf
			nQtdCB9:=0
			While CB9->(! Eof() .and. CB9_FILIAL+CB9_ORDSEP == xFilial("CB9")+cOrdSep)
				If CB9->(CB9_LOCAL+CB9_PROD+CB9_LOTECT+CB9_NUMLOT+CB9_NUMSER+CB9_VOLUME) == cArmazem+cProduto+cLoteNew+cSLoteNew+cNumSer+cVolume
					If Empty(nRecnoCB9)
						nRecnoCB9 := CB9->(Recno())
					EndIf
					nQtdCB9+=CB9->CB9_QTESEP
				EndIf
				CB9->(DbSkip())
			EndDo
			CB9->(DbGoto(nRecnoCB9)) // necessario posicionar no primeiro valido para a rotina   GrvEstCB9(...)
			If Empty(nQtdCB9)
				VtAlert(STR0119,STR0010,.t.,4000,3) //"Volume ou etiqueta invalida"###"Aviso"
				VtKeyboard(Chr(20))  // zera o get
				Return .f.
			EndIf
			If nQE > nQtdCB9
				VtAlert(STR0120,STR0010,.t.,4000,3) //"Quantidade informada maior do que separada"###"Aviso"
				VtKeyboard(Chr(20))  // zera o get
				Return .F.
			EndIf
		EndIf
	Else
		VtAlert(STR0067,STR0010,.t.,4000,3) //"Etiqueta invalida"###"Aviso"
		VtKeyboard(Chr(20))  // zera o get
		Return .F.
	EndIf
	AADD(aCB9Recno,CB9->(Recno())) 
Next
If ! VtYesNo(STR0121,STR0010,.t.)  //"Confirma o estorno?"###"Aviso"
	VtKeyboard(Chr(20))  // zera o get
	Return .F.
EndIf


For nP:= 1 to Len(aItensPallet)
	If UsaCB0("01")
		cTipo := CbRetTipo(aItensPallet[nP])
		If cTipo # "01"
			Loop
		Endif
		cEtiqueta:= aItensPallet[nP]
		aEtiqueta:= CBRetEti(cEtiqueta,"01")
		cProduto := aEtiqueta[1]
		nQE      := aEtiqueta[2]
		cLote    := aEtiqueta[16]
		cSLote   := aEtiqueta[17]
		nQtdLida := nQE
		CB9->(DbSetorder(1))
		If !CB9->(DbSeek(xFilial("CB9")+cOrdSep+Left(aItensPallet[nP],10)))
			Loop
		EndIf
		GrvEstCB9(nQtdLida)

	Else 
		CB9->(DbGoto(aCB9Recno[nP]))
		nQtdLida := nQE
		GrvEstCB9(nQtdLida)
	EndIf
Next nP
nQtde:= 1
VTGetRefresh("nQtde") //
VtKeyboard(Chr(20))  // zera o get
Return .f.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ EstProd  ³ Autor ³ ACD                   ³ Data ³ 15/02/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Expedicao                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD SOMENTE COM CODIGO INTERNO                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function EstProd()
Local aTela	     := VTSave()
Local cEtiqEnd   := Space(20)
Local cArmazem   := Space(Tamsx3("B1_LOCPAD")[1])
Local cEndereco  := Space(15)
Local cArm2      := Space(Tamsx3("B1_LOCPAD")[1])
Local cEnd2      := Space(15)
Local cProduto   := Space(48)
Local cIdVol     := Space(10)
Local cSubVolume := Space(10)
Local cEtiqueta  := Space(20)
Local cLote      := Space(10)
Local cSLote     := Space(10)
Local nQtde      := 1
Local nP			  := 0
Local nQE	     := 0
Local nTamEti1   := TamSx3("CB0_CODETI")[1]
Local nTamEti2   := TamSx3("CB0_CODET2")[1]-1
Local cEtiAux    := "" 
Private nQtdLida := 0
Private aItensPallet:= {}
Private cLoteNew := Space(10)
Private cSLoteNew:= Space(6)


While .t.
	cVolume    := Space(10)

	VTClear()
	If VTModelo()=="RF"
		@ 0,0 VtSay Padc(STR0110,VTMaxCol()) //"Estorno da leitura"
		If "01" $ CB7->CB7_TIPEXP
			@ 1,0 VTSay STR0063 //"Leia o volume"
			@ 2,0 VTGet cIdVol pict "@!" Valid VldVolEst(cIdVol,@cVolume)
		EndIf
		cProduto   := Space(48)
		If ! UsaCB0("01")
			@ 3,0 VTSay STR0047 VtGet nQtde pict cPictQtdExp valid nQtde > 0 when VtLastkey()==5 //"Qtde "
		EndIf
		@ 4,0 VTSay STR0048 //"Leia o produto"
		@ 5,0 VTGet cProduto pict "@!" VALID VTLastkey() == 5 .or. VldEstProd(cProduto,@nQtde,@cArmazem,@cEndereco,cVolume)
	Else // Mt44 e mt16
		@ 0,0 VtSay Padc(STR0110,VTMaxCol()) //"Estorno da leitura"
		If "01" $ CB7->CB7_TIPEXP
			@ 1,0 VTSay STR0063 VTGet cIdVol pict "@!" Valid VldVolEst(cIdVol,@cVolume) //"Leia o volume"
			VTRead
			If VtLastKey() == 27
				VTRestore(,,,,aTela)
				Return .f.
			Endif
		EndIf
		VTClear()
		cProduto   := Space(48)
		If ! UsaCB0("01")
			@ 0,0 VTSay STR0047 VtGet nQtde pict cPictQtdExp valid nQtde > 0 when VtLastkey()==5  //"Qtde "
		EndIf
		@ 1,0 VTSay STR0039 VTGet cProduto pict "@!" VALID VTLastkey() == 5 .or. VldEstProd(cProduto,@nQtde,@cArmazem,@cEndereco,cVolume) //"Produto"
	EndIf
	VTRead
	If VtLastKey() == 27
		VTRestore(,,,,aTela)
		Return .f.
	Endif
	VtClear()
	If Empty(cArm2+cEnd2) .or. (cArm2+cEnd2 # cArmazem+cEndereco)
		If VtModelo()=="RF"
			@ 0,0 VTSay STR0028 //"Va para o endereco"
			@ 1,0 VTSay cArmazem+"-"+cEndereco
		ElseIf VtModelo()=="MT44"
			@ 0,0 VTSay STR0028+" "+cArmazem+"-"+cEndereco //"Va para o endereco"
		ElseIf VtModelo()=="MT16"
			@ 0,0 VTSay STR0028 //"Va para o Endereco"
			@ 1,0 VTSay cArmazem+"-"+cEndereco
		EndIf
		cArm2   := cArmazem
		cEnd2   := cEndereco
		cEtiqEnd:= Space(20)
		If GETMV("MV_CONFEND") # "1"
			If VtModelo()=="RF"
				@ 4,0 VTPause STR0025 //"Enter para continuar"
			ElseIf VtModelo()=="MT44"
				@ 1,0 VTPause STR0025 //"Enter para continuar"
			Else
				VTClearBuffer()
				VtInkey(0)
			EndIf
		Else
			If VtModelo()=="RF"
				@ 4,0 VTSay STR0030 //"Leia o endereco"
				If UsaCB0("02")
					@ 5,0 VTGet cEtiqEnd pict "@!" valid VldEnd(@cArmazem,@cEndereco,cEtiqEnd,2)
				Else
					@ 5,0 VTGet cArmazem pict "@!" valid ! Empty(cArmazem)
					@ 5,3 VTSay "-" VTGet cEndereco pict "@!" valid VtLastKey()==5 .or. VldEnd(@cArmazem,@cEndereco,cEtiqEnd,2)
				EndIf
			ElseIf VtModelo()=="MT44"
				@ 1,0 VTSay STR0030 //"Leia o endereco"
				If UsaCB0("02")
					@ 1,19 VTGet cEtiqEnd pict "@!" valid VldEnd(@cArmazem,@cEndereco,cEtiqEnd,2)
				Else
					@ 1,19 VTGet cArmazem pict "@!" valid ! Empty(cArmazem)
					@ 1,22 VTSay "-" VTGet cEndereco pict "@!" valid VtLastKey()==5 .or. VldEnd(@cArmazem,@cEndereco,cEtiqEnd,2)
				EndIf
			ElseIf VtModelo()=="MT16"
				VTClearBuffer()
				VtInkey(0)
				VtClear()
				@ 0,0 VTSay STR0030 //"Leia o endereco"
				If UsaCB0("02")
					@ 1,0 VTGet cEtiqEnd pict "@!" valid VldEnd(@cArmazem,@cEndereco,cEtiqEnd,2)
				Else
					@ 1,0 VTGet cArmazem pict "@!" valid ! Empty(cArmazem)
					@ 1,3 VTSay "-" VTGet cEndereco pict "@!" valid VtLastKey()==5 .or. VldEnd(@cArmazem,@cEndereco,cEtiqEnd,2)
				EndIf
			EndIf
			VTRead
		Endif
	Endif
	If VtLastKey() == 27
		VTRestore(,,,,aTela)
		Return .f.
	Endif
	If ! VtYesNo(STR0121,STR0010,.t.) //"Confirma o estorno?"###"Aviso"
		Loop
	EndIf
	For nP:= 1 to Len(aItensPallet)
		cEtiqueta:= aItensPallet[nP]
		aEtiqueta:= CBRetEti(cEtiqueta,"01")
		cProduto := aEtiqueta[1]
		nQE      := aEtiqueta[2]
		cLote    := aEtiqueta[16]
		cSLote   := aEtiqueta[17]
		
		// Verifica se valida pelo codigo interno ou de cliente
		If Len(Alltrim(aItensPallet[nP])) <=  nTamEti1 // Codigo Interno 
			cEtiAux := Left(aItensPallet[nP],nTamEti1) 
		ElseIf Len(Alltrim(aItensPallet[nP])) ==  nTamEti2 // Codigo Cliente
			cEtiAux := u_A166RetEti(Left(aItensPallet[nP],nTamEti2))
		EndIf
		
		CB9->(DbSetorder(1))
		If CB9->(DbSeek(xFilial("CB9")+cOrdSep+cEtiAux))
			GrvEstCB9(nQE)
		EndIf
	Next
	If VtLastKey() == 27
		Exit
	Endif
Enddo
VTRestore(,,,,aTela)
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³VldEstProd³ Autor ³ ACD                   ³ Data ³ 03/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Validacao da etiqueta para fazer estorno / devolucao        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldEstProd(cEProduto,nQtde,cArmazem,cEndereco,cVolume)
Local  aEtiqueta
Local  nP
Local  lIsPallet:= .T.
Local nTamEti1   := TamSx3("CB0_CODETI")[1]
Local nTamEti2   := TamSx3("CB0_CODET2")[1]-1
Local cEtiAux    := ""
Private nQtdLida :=0

If Empty(cEProduto)
	Return .f.
EndIf

aItensPallet := CBItPallet(cEProduto)
If Len(aItensPallet) == 0
	aItensPallet:={cEProduto}
	lIsPallet := .f.
EndIf

For nP:= 1 to Len(aItensPallet)
	cEtiqueta:= aItensPallet[nP]
	aEtiqueta:= CBRetEti(cEtiqueta,"01")
	If Empty(aEtiqueta)
		VtAlert(STR0067,STR0010,.t.,4000,3) //"Etiqueta invalida"###"Aviso"
		VtKeyboard(Chr(20))  // zera o get
		Return .f.
	EndIf
	If ! lIsPallet
		If ! Empty(CB0->CB0_PALLET)
			VTALERT(STR0086,STR0010,.T.,4000,3) //"Etiqueta invalida, Produto pertence a um Pallet"###"Aviso"
			VtKeyboard(Chr(20))  // zera o get
			Return .f.
		Endif
	Endif

	// Verifica se valida pelo codigo interno ou de cliente
	If Len(Alltrim(aItensPallet[nP])) <=  nTamEti1 // Codigo Interno 
		cEtiAux := Left(aItensPallet[nP],nTamEti1)
	ElseIf Len(Alltrim(aItensPallet[nP])) ==  nTamEti2 // Codigo Cliente
		cEtiAux := u_A166RetEti(Left(aItensPallet[nP],nTamEti2))
	EndIf
	
	CB9->(DbSetorder(1))
	If ! CB9->(DbSeek(xFilial("CB9")+cOrdSep+cEtiAux))
		VtAlert(STR0117,STR0010,.t.,4000,3) //"Produto nao separado"###"Aviso"
		VtKeyboard(Chr(20))  // zera o get
		Return .F.
	EndIf
Next
cArmazem := CB0->CB0_LOCAL
cEndereco:= CB0->CB0_LOCALI
Return .t.



Static Function MSCBFSem()
Local nC:= 0
__nSem := -1
While __nSem  < 0
	__nSem  := MSFCreate("V166"+cOrdSep+STR0135)
	IF  __nSem  < 0
		SLeep(50)
		nC++
		If nC == 3
			Return .f.
		EndIf
	EndIf
EndDo
FWrite(__nSem,STR0122+cCodOpe+STR0123+cOrdSep) //"Operador: "###" Ordem de Separacao: "
Return .t.

Static Function MSCBASem()
If __nSem > 0
	Fclose(__nSem)
	FErase("V166"+cOrdSep+STR0135)
EndIf
Return 10




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ExistCB9Sp³ Autor ³ ACD                   ³ Data ³ 15/02/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Verifica se existe algum produto ja separado para a ordem  ³±±
±±³          ³ de separacao informada.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ cOrdSep : codigo da ordem de separacao a ser analisada.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Logico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ExistCB9Sp(cOrdSep)
CB9->(DBSetOrder(1))
CB9->(DbSeek(xFilial("CB9")+cOrdSep))
While CB9->(! Eof() .and. CB9_FILIAL+CB9_ORDSEP == xFilial("CB9")+cOrdSep)
	If ! Empty(CB9->CB9_QTESEP)
		Return .T.
	EndIf
	CB9->(DbSkip())
Enddo
Return .F.







/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ EstItemPv ³ Autor ³ ACD                 ³ Data ³ 23/02/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Estorna itens do Pedido de Vendas                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function EstItemPv()
Local  aSvAlias     := GetArea()
Local  aSvCB8       := GetArea("CB8")
Local  aSvSC6       := GetArea("SC6")
Local  aSvSB7       := GetArea("SB7")
Local  aItensDiverg := {}
Local  nPos, i
Local  cPRESEP := CB7->CB7_PRESEP

// Verifica se a Ordem de separacao possui pre-separacao se possuir verificar se existe divergencia
// excluindo o item do pedido de venda.  
If !Empty(CB7->CB7_PRESEP)
	CB7->(DbSetOrder(1))
	If CB7->(DbSeek(xFilial("CB7")+cPRESEP))
		If CB7->CB7_DIVERG # "1"  
	   		RestArea(aSvSB7)
		EndIf 
		cOrdSep := cPRESEP	
	EndIf
EndIf

CB8->(DbSetOrder(1))
CB8->(DbSeek(xFilial("CB8")+CB7->CB7_ORDSEP))

If CB8->CB8_CFLOTE <> "1" 
	u_v166TcLote (CB7->CB7_ORDSEP)	
EndIf

If CB7->CB7_ORIGEM # "1" .or. CB7->CB7_DIVERG # "1"
	Return
EndIf

CB8->(DbSetOrder(1))
CB8->(DbSeek(xFilial("CB8")+CB7->CB7_ORDSEP))
While CB8->(!Eof() .and. CB8_ORDSEP == CB7->CB7_ORDSEP)
	If AllTrim(CB8->CB8_OCOSEP) # cDivItemPv
		CB8->(DbSkip())
		Loop
	EndIf
	If (Ascan(aItensDiverg,{|x| x[1]+x[2]+x[3]+x[6]+x[7]+x[8]== ; 
		CB8->(CB8_PEDIDO+CB8_ITEM+CB8_PROD+CB8_LOCAL+CB8_LCALIZ+CB8_SEQUEN)})) == 0 
		aAdd(aItensDiverg,{CB8->CB8_PEDIDO,CB8->CB8_ITEM,CB8->CB8_PROD,If(CB8->(CB8_QTDORI-CB8_SALDOS)==0,CB8->CB8_QTDORI,CB8->(CB8_QTDORI-CB8_SALDOS)),CB8->(Recno()),CB8->CB8_LOCAL,CB8->CB8_LCALIZ,CB8->CB8_SEQUEN}) 
	EndIf
	CB8->(DbSkip())
EndDo
If Empty(aItensDiverg)
	RestArea(aSvSC6)
	RestArea(aSvCB8)
	RestArea(aSvAlias)
	Return
EndIf

Libera(aItensDiverg)  //Estorna a liberacao de credito/estoque dos itens divergentes ja liberados

// ---- Exclusao dos itens da Ordem de Separacao com divergencia (MV_DIVERPV):
For i:=1 to len(aItensDiverg)
	CB8->(DbGoto(aItensDiverg[i][5]))
	RecLock("CB8")
	CB8->(DbDelete())
	CB8->(MsUnlock())

	// ---- Exclusao dos itens separados com divergencias
	CB9->(DbSetOrder(9))
	CB9->(DbSeek(xFilial("CB9")+CB8->(CB8_ORDSEP+CB8_PROD+CB8_LOCAL)))
	While CB9->(! Eof() .and. CB9_FILIAL+CB9_ORDSEP+CB9_PROD+CB9_LOCAL == xFilial("CB9")+CB8->(CB8_ORDSEP+CB8_PROD+CB8_LOCAL))
		RecLock("CB9")
		CB9->(DbDelete())
		CB9->(MsUnlock())
		CB9->(DbSkip())
	EndDo
Next i

// ---- Alteracao do CB7:
RecLock("CB7")
CB7->CB7_DIVERG := ""
CB7->(MsUnlock())

RestArea(aSvSB7)  
RestArea(aSvSC6)
RestArea(aSvCB8)
RestArea(aSvAlias)
Return




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ Libera   ³ Autor ³ ACD                   ³ Data ³ 03/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Faz a liberacao do Pedido de Venda para a geracao da NF    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Libera(aItensDiverg)
Local nX,nI,ny
Local nPosItemDiv
Local nQtdLib   := 0
Local lContinua := .f.
Local lRefazSC9 := .f.
Local aPedidos  := {}
Local aEmp      := {}
Local aPvNfs    := {}
Local aCB8      := CB8->( GetArea("CB8") )
Local lACD166FLIB := .F.
Default aItensDiverg := {}


CB8->(DbSetOrder(1))
CB8->(DbSeek(xFilial("CB8")+cOrdSep))
While  CB8->(! Eof() .AND. CB8_FILIAL+CB8_ORDSEP==xFilial("CB8")+cOrdSep)
	If Ascan(aPedidos,{|x| x[1]+x[2]== CB8->(CB8_PEDIDO+CB8_ITEM)}) == 0
		aAdd(aPedidos,{CB8->CB8_PEDIDO,CB8->CB8_ITEM})
	EndIf
	CB8->(DbSkip())
	Loop
EndDo

aPvlNfs  :={}
For nX:= 1 to len(aPedidos)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Libera quantidade embarcada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SC5->(dbSetOrder(1))
	SC5->(DbSeek(xFilial("SC5")+aPedidos[nx,1]))
	SC6->(DbSetOrder(1))
	SC6->(DbSeek(xFilial("SC6")+aPedidos[nx,1]+aPedidos[nx,2]))
	SC9->(DbSetOrder(1))
	If !SC9->(DbSeek(xFilial("SC9")+SC6->C6_NUM+aPedidos[nx,2]))
		While SC6->(!Eof() .and. C6_FILIAL+C6_NUM+C6_ITEM==xFilial("SC6")+aItensDiverg[nX,1]+aItensDiverg[nx,2])
			aEmp := LoadEmpEst()
			nQtdLib := SC6->C6_QTDVEN
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ LIBERA (Pode fazer a liberacao novamente caso com novos lotes³
			//³         caso possua)                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MaLibDoFat(SC6->(Recno()),nQtdLib,.T.,.T.,.F.,.F.,	.F.,.F.,	NIL,{||SC9->C9_ORDSEP := cOrdSep},aEmp,.T.)
			SC6->(DbSkip())
		EndDo
		Loop
	EndIf
    
	ny:= nx
	While SC6->(!Eof() .and. C6_FILIAL+C6_NUM+C6_ITEM==xFilial("SC6")+aPedidos[ny,1]+aPedidos[ny,2])
		If !Empty(aItensDiverg)
			If Empty(Ascan(aItensDiverg,{|x| x[1]+x[2]+x[3]== SC6->(C6_NUM+C6_ITEM+C6_PRODUTO)}))
				SC6->(DbSkip())
				Loop
				ny ++
			EndIf
		EndIf
		nQtdLib   := SC6->C6_QTDVEN
		lContinua := .f.
		While SC9->(! Eof() .and. C9_FILIAL+C9_PEDIDO+C9_ITEM==xFilial("SC9")+SC6->(C6_NUM+C6_ITEM))
			If Empty(SC9->C9_NFISCAL) .and. SC9->C9_AGREG == CB7->CB7_AGREG
				lContinua:= .t.
				Exit
			EndIf
			SC9->(DbSkip())
		EndDo
		If ! lContinua
			SC6->(DbSkip())
			Loop
		EndIf
        
		If ExistBlock("ACD166FLIB")
			// Ponto de entrada para forcar a liberacao de pedidos:
			lACD166FLIB := ExecBlock("ACD166FLIB",.F.,.F.)
			lACD166FLIB := (If(ValType(lACD166FLIB) == "L",lACD166FLIB,.F.))
		Endif

		//Esta validacao sera verdadeira se o produto tiver rastro e nao houver verficacao no momento da leitura
		//sendo assim sendo necessario estonar o SDC e gera outro conforme os itens lidos pelo coletor.
		//ou se o item do pedido estiver marcado com divergencia da leitura o mesmo devera ser estornado e sera
		//necessario liberar novamente sem o vinculo da ordem de separacao.
		If (RASTRO(SC6->C6_PRODUTO) .AND. CB8->CB8_CFLOTE <> "1" ) .or. !Empty(aItensDiverg) .or. lACD166FLIB
			aEmp := LoadEmpEst()
			u_A166AvLb(aEmp,aItensDiverg) 
		EndIf

		SC9->(DbSetOrder(1))
		SC9->(DbSeek(xFilial("SC9")+SC6->(C6_NUM+C6_ITEM)))               //FILIAL+NUMERO+ITEM
		While SC9->(! Eof() .and. C9_FILIAL+C9_PEDIDO+C9_ITEM==xFilial("SC9")+SC6->(C6_NUM+C6_ITEM))
			If ! Empty(SC9->C9_NFISCAL) .or. SC9->C9_AGREG # CB7->CB7_AGREG .or. SC9->C9_ORDSEP # CB7->CB7_ORDSEP
				SC9->(DbSkip())
				Loop
			EndIf
			SE4->(DbSetOrder(1))
			SE4->(DbSeek(xFilial("SE4")+SC5->C5_CONDPAG))
			SB1->(DbSetOrder(1))
			SB1->(DbSeek(xFilial("SB1")+SC6->C6_PRODUTO))              //FILIAL+PRODUTO
			SB2->(DbSetOrder(1))
			SB2->(DbSeek(xFilial("SB2")+SC6->(C6_PRODUTO+C6_LOCAL)))  //FILIAL+PRODUTO+LOCAL
			SF4->(DbSetOrder(1))
			SF4->(DbSeek(xFilial("SF4")+SC6->C6_TES) )                 //FILIAL+CODIGO
			SC9->(aadd(aPvlNfs,{C9_PEDIDO,;
			C9_ITEM,;
			C9_SEQUEN,;
			C9_QTDLIB,;
			C9_PRCVEN,;
			C9_PRODUTO,;
			(SF4->F4_ISS=="S"),;
			SC9->(RecNo()),;
			SC5->(RecNo()),;
			SC6->(RecNo()),;
			SE4->(RecNo()),;
			SB1->(RecNo()),;
			SB2->(RecNo()),;
			SF4->(RecNo())}))
			SC9->(DbSkip())
		EndDo
		SC6->(DbSkip())
	Enddo
Next

CB8->(RestArea(aCB8))
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ LoadEmpEst      ³ Autor ³ ACD            ³ Data ³ 21/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Reajusta o empenho dos produtos separados caso necessario  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LoadEmpEst(lLotSug)
Local aEmp:={}
Local aEtiqueta:={}
Default lLotSug := .T.

CB9->(DBSetOrder(11))
CB9->(DbSeek(xFilial("CB9")+CB7->CB7_ORDSEP+SC6->C6_ITEM+SC6->C6_NUM))
While CB9->(! Eof() .and. CB9_FILIAL+CB9_ORDSEP+CB9_ITESEP+CB9_PEDIDO == xFilial("CB9")+CB7->CB7_ORDSEP+SC6->C6_ITEM+SC6->C6_NUM)
    If !lLotSug
		nPos :=ascan(aEmp,{|x| x[1]+x[2]+x[3]+x[4]+x[11] == CB9->(CB9_LOTECT+CB9_NUMLOTE+CB9_LCALIZ+CB9_NSERSU+CB9_LOCAL)})
		If Empty(nPos)
			CB9->(aadd(aEmp,{CB9_LOTECT,CB9_NUMLOTE,CB9_LCALIZ,CB9_NSERSU,CB9_QTESEP,ConvUM(CB9_PROD,CB9_QTESEP,0,2),,,,,CB9_LOCAL,0}))
		Else
			aEmp[nPos,5] +=CB9->CB9_QTESEP
		EndIf
	Else 
		nPos :=ascan(aEmp,{|x| x[1]+x[2]+x[3]+x[4]+x[11] == CB9->(CB9_LOTSUG+CB9_SLOTSUG+CB9_LCALIZ+CB9_NSERSU+CB9_LOCAL)})
		If Empty(nPos)
			CB9->(aadd(aEmp,{CB9_LOTSUG,CB9_SLOTSUG,CB9_LCALIZ,CB9_NSERSU,CB9_QTESEP,ConvUM(CB9_PROD,CB9_QTESEP,0,2),,,,,CB9_LOCAL,0}))
		Else
			aEmp[nPos,5] +=CB9->CB9_QTESEP
		EndIf
	EndIf
	If ! Empty(CB9->CB9_CODETI)
		aEtiqueta := CBRetEti(CB9->CB9_CODETI,"01")
		If ! Empty(aEtiqueta)
			aEtiqueta[13]:= CB7->CB7_NOTA
			aEtiqueta[14]:= CB7->CB7_SERIE
			CBGrvEti("01",aEtiqueta,CB9->CB9_CODETI)
		EndIf
	EndIf
	CB9->(DBSkip())
EndDo
Return aEmp


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ RequisitOP ³ Autor ³ ACD                 ³ Data ³ 03/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Executa rotina automatica de requisicao - MATA240          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RequisitOP(lEstorno)
Local aMata      := {}
Local aEmp       := {}
Local dValid     := ctod('')
Local nModuloOld := nModulo
Local cItem      := ""
Local aCab       := {}
Local aItens     := {}
Local aCB8       := CB8->( GetArea("CB8") )
Local aSD3       := GetArea('SD3')
Local cTrt       := ""
Local n1         := 0
Local aRetPESD3  := {}
Local lEstReq    := .F.
Private nModulo  := 4
Private cTM      := GETMV("MV_CBREQD3")
Private cDistAut := GETMV("MV_DISTAUT")
Default lEstorno := .F.

/*
SANDRO E ERIKE:

- Criei um campo para controle do N.Docto na separacao: CB9_DOC cujo contira o documento D3_DOC.
  O mesmo deverah ser criado no ATUSX, certo!

BY ERIKE : O campo ja foi criado no ATUSX
*/

If ! lEstorno
	If ! VTYesNo(STR0124,STR0010,.t.) //"Confirma a requisicao dos itens?"###"Aviso"
		Return .f.
	EndIf
Else
	If ! VTYesNo(STR0125,STR0010,.t.) //"Confirma o estorno da requisicao dos itens?"###"Aviso"
		Return .f.
	EndIf
EndIf

VTMSG(STR0126) //"Processando"

aEmp := u_A166AvEm(lEstorno)

Begin Transaction
	SB1->(DbSetOrder(1))
	CB8->(DbSetOrder(4))
	CB9->(DBSetOrder(1))
	CB9->(DbSeek(xFilial("CB9")+CB7->CB7_ORDSEP))
	While CB9->(! Eof() .And. xFilial("CB9")+CB7->CB7_ORDSEP == CB9_FILIAL+CB9_ORDSEP)
		If	If(lEstorno,!Empty(CB9->CB9_DOC),Empty(CB9->CB9_DOC))
			If	(n1 := aScan(aEmp,{|x| x[1]+x[2]+x[3]+x[4]+x[5]==CB9->(CB9_PROD+CB9_LOCAL+CB9_LCALIZ+CB9_LOTSUG+CB9_SLOTSU) .And. x[6]==CB9->CB9_QTESEP}))>0
				If lEstorno .AND. CBArmProc(CB9->CB9_PROD,cTM) .AND. !Empty(cDistAut)
					//Usuario deve estornar o enderecamento do Armazem de Processo (MV_DISTAUT), atraves do Protheus
					//para posteriormente estornar a requisicao e a separacao atraves desta rotina
					lEstReq := .T.
					VTBeep(2)
					VTAlert(STR0136,STR0010,.T.,6000)//"Existem produtos enderecados para o Armazem de processo!","Aviso"
					DisarmTransaction()
					Break
				Endif
				cTRT := aEmp[n1,7]
				aDel(aEmp,n1)
				aSize(aEmp,Len(aEmp)-1)
				CB8->(DbSeek(xFilial("CB8")+CB9->(CB9_ORDSEP+CB9_ITESEP+CB9_PROD+CB9_LOCAL+CB9_LCALIZ+CB9_LOTSUG+CB9_SLOTSU+CB9_NUMSER)))
				SB1->(DbSeek(xFilial("SB1")+CB9->CB9_PROD))
				aMata  := {}
				If	!lEstorno
					aadd(aMata,{"D3_TM"  ,cTM				,nil})
					aadd(aMata,{"D3_DOC" ,NextDoc()			,nil})
				Else
					aadd(aMata,{"D3_DOC" ,CB9->CB9_DOC		,nil})
				EndIf
				aadd(aMata,{"D3_COD"    ,CB9->CB9_PROD		,nil})
				aadd(aMata,{"D3_UM"     ,SB1->B1_UM			,nil})
				aadd(aMata,{"D3_QUANT"  ,CB9->CB9_QTESEP	,nil})
				aadd(aMata,{"D3_LOCAL"  ,CB9->CB9_LOCAL		,nil})
				aadd(aMata,{"D3_LOCALIZ",CB9->CB9_LCALIZ	,nil})
				aadd(aMata,{"D3_LOTECTL",CB9->CB9_LOTECT	,nil})
				aadd(aMata,{"D3_NUMLOTE",CB9->CB9_NUMLOT	,nil})
				If !CBArmProc(CB9->CB9_PROD,cTM)
					aadd(aMata,{"D3_OP"     ,CB8->CB8_OP		,nil})
				Endif
				aadd(aMata,{"D3_EMISSAO",dDataBase			,nil})
				aadd(aMata,{"D3_TRT"    ,cTRT				,nil})
				If	Rastro(CB9->CB9_PROD)
					dValid := dDataBase+SB1->B1_PRVALID
					aadd(aMata,{"D3_LOTECTL",CB9->CB9_LOTECT	,nil})
					aadd(aMata,{"D3_NUMLOTE",CB9->CB9_NUMLOT   	,nil})
					aadd(aMata,{"D3_DTVALID",dValid            	,nil})
				EndIf
				If	ExistBlock("ACD166RQ")
					aRetPESD3 := ExecBlock("ACD166RQ",.F.,.F.,{aMata})
					If	Valtype(aRetPESD3) == 'A'
						aMata := aClone(aRetPESD3)
					EndIf
				EndIf
				If	lEstorno
					aadd(aMata,{"INDEX"  ,2						,nil}) // Ordem do indice SD3(2) = D3_FILIAL+D3_DOC+D3_COD
				Endif
				lMSErroAuto := .F.
				lMSHelpAuto := .T.
				SD3->(DbSetOrder(2))
				SD3->(DbSeek(xFilial("SD3")+CB9->CB9_DOC))
				MSExecAuto({|x,y|MATA240(x,y)},aMata,If(!lEstorno,3,5))
				lMSHelpAuto := .F.
				If	lMSErroAuto
					VTBeep(2)
					VTAlert(STR0029+cTM,STR0010,.T.,6000) //"Falha na gravacao movimentacao TM "###"Aviso"
					DisarmTransaction()
					Break
				EndIf
				RecLock("CB9",.F.)
				CB9->CB9_DOC := If(lEstorno,Space(TamSx3("CB9_DOC")[1]),SD3->D3_DOC)
				CB9->(MsUnlock())
			EndIf
		EndIf
		CB9->(DbSkip())
	EndDo
	nModulo := nModuloOld
	CB7->(RecLock("CB7"))
	If	lEstorno
		CB7->CB7_REQOP := "0"
	Else
		CB7->CB7_REQOP := "1"
	EndIf
	CB7->(MsUnlock())
End Transaction
If	lMSErroAuto
	VTDispFile(NomeAutoLog(),.t.)
EndIf

CB8->(RestArea(aCB8))
SD3->(RestArea(aSD3))
Return !lMSErroAuto .OR. !lEstReq


Static Function NextDoc()
Local aSvAlias:=GetArea()
Local aSvAliasD3:=GetArea("SD3")
Local cDoc := Space(TamSx3("D3_DOC")[1])

SD3->(DbSetOrder(2))
cDoc := NextNumero("SD3",2,"D3_DOC",.T.)
While SD3->(DbSeek(xFilial("SD3")+cDoc))
	cDoc := Soma1(cDoc,Len(SD3->D3_DOC))
Enddo

RestArea(aSvAliasD3)
RestArea(aSvAlias)
Return cDoc

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A166AvEm³ Autor ³ Flavio Luiz Vicco     ³ Data ³ 08/03/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida se pode baixar o empenho e campo _TRT               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A166AvEm(lEstorno)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ lEstorno = .T. - Estorno                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Array = Empenhos                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACDV166                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function A166AvEm(lEstorno)
Local aEmp     := {}
Local n1       := 0
Local nTam     := TamSx3("CB7_OP")[1]
Local aAreaCB8 := GetArea("CB8")
Local aAreaSD4 := GetArea("SD4")
Local aAreaSDC := GetArea("SDC")
CB8->(DbSetOrder(6))
SDC->(DbSetOrder(2))
SD4->(DbSetOrder(2))
SD4->(DbSeek(xFilial('SD4')+CB7->CB7_OP))
While SD4->(!Eof() .And. D4_FILIAL+Left(D4_OP,nTam) == xFilial('SD4')+CB7->CB7_OP)
	If	If(lEstorno,.T.,SD4->D4_QUANT > 0)
		If !CBArmProc(SD4->D4_COD,cTM) .AND. Localiza(SD4->D4_COD)
			SDC->(DbSeek(SD4->(xFilial('SDC')+D4_COD+D4_LOCAL+D4_OP+D4_TRT)))
			While SDC->(!Eof() .And. DC_FILIAL+DC_PRODUTO+DC_LOCAL+DC_OP+DC_TRT == SD4->(xFilial('SD4')+D4_COD+D4_LOCAL+D4_OP+D4_TRT))
				If	If(lEstorno,.T.,SDC->DC_QUANT > 0)
					If	(n1:=aScan(aEmp,{|x| x[1]+x[2]==SDC->(DC_PRODUTO+DC_TRT)}))==0
						SDC->(aAdd(aEmp,{DC_PRODUTO, DC_LOCAL, DC_LOCALIZ, DC_LOTECTL, DC_NUMLOTE, If(lEstorno,DC_QTDORIG,DC_QUANT), DC_TRT}))
					Else
						aEmp[n1,6] += SDC->DC_QUANT
					EndIf
				EndIf
				SDC->(DbSkip())				
			EndDo
		ElseIf CBArmProc(SD4->D4_COD,cTM)
			CB8->(DBSeek(xFilial("CB8")+CB7->CB7_OP))
			While CB8->(!Eof() .AND. CB8_FILIAL+CB8_OP == xFilial("CB8")+CB7->CB7_OP)
				If (CB8->CB8_PROD <> SD4->D4_COD)
					CB8->(DbSkip())
					Loop
				Endif
				If	(n1:=aScan(aEmp,{|x| x[1]+x[2]+x[3]+x[4]+x[5]==CB8->(CB8_PROD+CB8_LOCAL+CB8_LCALIZ+CB8_LOTECT+CB8_NUMLOT)}))==0
					CB8->(aAdd(aEmp,{CB8_PROD, CB8_LOCAL, CB8_LCALIZ, CB8_LOTECT, CB8_NUMLOT, If(lEstorno,CB8_QTDORI,CB8_QTDORI), SD4->D4_TRT}))
				Else
					aEmp[n1,6] += CB8->CB8_QTDORI
				EndIf
				CB8->(DbSkip())
			Enddo
		Else
			If	(n1:=aScan(aEmp,{|x| x[1]+x[2]==SD4->(D4_COD+D4_TRT)}))==0
				SD4->(aAdd(aEmp,{D4_COD, D4_LOCAL, Space(TamSX3("BF_LOCALIZ")[01]), D4_LOTECTL, D4_NUMLOTE, If(lEstorno,D4_QTDEORI,D4_QUANT), D4_TRT}))
			Else
				aEmp[n1,6] += SD4->D4_QUANT
			EndIf
		EndIf
	EndIf
	SD4->(DbSkip())
EndDo             
RestArea(aAreaSDC)
RestArea(aAreaSD4)
RestArea(aAreaCB8)
Return aEmp

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A166VldCB9³ Autor ³ Felipe Nunes de Toledo³ Data ³ 15/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida se a etiqueta ja foi separada.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A166VldCB9(cProd, cCodEti)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ cProd     = Cod. Produto                                   ³±±
±±³          ³ cCodEti   = Cod. Etiqueta                                  ³±±
±±³          ³ lPreSep   = Verifica Pre-Separacao                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Logico = (.T.) Ja separada  / (.F.) Nao separada           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACDV166 / ACDV165                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function A166VldCB9(cProd, cCodEti, lPreSep)
Local cSeekCB9  := ""
Local lRet      := .F.
Local aArea     := { CB7->(GetArea()), CB9->(GetArea()) }

Default lPreSep := .F.

CB9->(DbSetOrder(3))
If CB9->(DbSeek(cSeekCB9 := xFilial("CB9")+cProd+cCodEti))
	If lPreSep
		lRet := .T.
	EndIf
	Do While !lRet .And. CB9->(CB9_FILIAL+CB9_PROD+CB9_CODETI) == cSeekCB9
		CB7->(DbSetOrder(1))
		If CB7->(DbSeek(xFilial("CB7")+CB9->CB9_ORDSEP)) .And. !("09*" $ CB7->CB7_TIPEXP)
			lRet := .T.
			Exit
		EndIf
		CB9->(dbSkip())
	EndDo
EndIf

RestArea(aArea[1])
RestArea(aArea[2])
Return lRet

// -------------------------------------------------------------------------------------
/*/{Protheus.doc} SubNSer
Faz a troca do numero de serie selecionado pelo sistema na liberação do PV;
 pelo numero de serie lido pelo operador no ato da separacao

@author: Aecio Ferreira Gomes
@since: 25/09/2013
@Obs: ACDV166
/*/
// -------------------------------------------------------------------------------------
Static Function SubNSer(cLote,cSLote,cEndNew,cNumSer,cSequen)
Local aSvAlias		:= GetArea()
Local aSvSC5		:= GetArea("SC5")
Local aSvSC6		:= GetArea("SC6")
Local aSvSC9		:= GetArea("SC9")
Local aSvCB8		:= GetArea("CB8")
Local aSvSB7		:= GetArea("SB7")
Local aSvCB9		:= GetArea("CB9")
Local aCampos		:= {}
Local aDados		:= {}
Local cAlias1 		:= "TMPNSSUG"
Local cAlias2 		:= "TMPNSLIDO"
Local cStPVSug 		:= ""
Local cStPVLid 		:= ""
Local nQuant 		:= 0
Local nQuant2       := 0
Local nBaixa        := 0
Local nBaixa2		:= 0
Local nRegC5Sug		:= 0
Local nRegC5Lid		:= 0
Local nPos			:= 0
Local nX			:= 0
Local lRastro		:= .F.

Default cSequen		:= ""

If Select(cAlias1) <= 0 
   Return
EndIf

If (cAlias1)->REG > 0  
	lRastro := Rastro((cAlias1)->DC_PRODUTO)

	Begin Transaction	
	
	If Select(cAlias2) > 0 .And. (cAlias2)->REG > 0
			
		If SC9->(dbSeek(xFilial("SC9")+(cAlias2)->(DC_PEDIDO+DC_ITEM+DC_SEQ+DC_PRODUTO)))		

			// Atualiza a liberação do pedido de vendas quando produto controlar lote e for diferente do lote sugerido
			If lRastro .And. (cAlias2)->(DC_LOTECTL+DC_NUMLOTE) # (cAlias1)->(DC_LOTECTL+DC_NUMLOTE)  
				AtuLibPV(@cSequen,cAlias1,"DC_LOTECTL","DC_NUMLOTE")
			EndIf	
			
			// Atualiza o empenho 
			aCampos := SDC->(dbStruct())
			SDC->(dbGoTo((cAlias1)->REG))
			RecLock("SDC",.F.)
			SDC->(dbDelete())
			SDC->(MsUnlock())
			
			RecLock("SDC",.T.)
			For nX:= 1 To Len(aCampos)
				If (aCampos[nX,1] $ "DC_LOTECTL|DC_NUMLOTE|DC_LOCALIZ|DC_NUMSERI")
					&(aCampos[nX,1]) := (cAlias2)->&(aCampos[nX,1])
					Loop
				EndIf	 	
				If(aCampos[nX,1] $ "DC_SEQ|DC_TRT")
					&(aCampos[nX,1]) := cSequen
					Loop	
				EndIf
				&(aCampos[nX,1]) := (cAlias1)->&(aCampos[nX,1])
			Next	
			SDC->(MsUnlock())
		EndIf

		If SC9->(dbSeek(xFilial("SC9")+(cAlias1)->(DC_PEDIDO+DC_ITEM+DC_SEQ+DC_PRODUTO)))
			
			// Atualiza a liberação do pedido de vendas quando produto controlar lote e for diferente do lote sugerido
			If lRastro .And. (cAlias2)->(DC_LOTECTL+DC_NUMLOTE) # (cAlias1)->(DC_LOTECTL+DC_NUMLOTE)  
				AtuLibPV(@cSequen,cAlias2,"DC_LOTECTL","DC_NUMLOTE")
			EndIf

			// Atualiza o empenho 
			aCampos := SDC->(dbStruct())
			SDC->(dbGoTo((cAlias2)->REG))
			RecLock("SDC",.F.)
			SDC->(dbDelete())
			SDC->(MsUnlock())
	
			RecLock("SDC",.T.)
			For nX:= 1 To Len(aCampos)				
				If (aCampos[nX,1] $ "DC_LOTECTL|DC_NUMLOTE|DC_LOCALIZ|DC_NUMSERI")   
					&(aCampos[nX,1]) := (cAlias1)->&(aCampos[nX,1])
					Loop
				EndIf	 	
				If(aCampos[nX,1] $ "DC_SEQ|DC_TRT")
					&(aCampos[nX,1]) := cSequen
					Loop	
				EndIf
				&(aCampos[nX,1]) := (cAlias2)->&(aCampos[nX,1])		
			Next	
			SDC->(MsUnlock())
		EndIf	
		// Guarda os dados do registro lido
		cLote	:= (cAlias2)->DC_LOTECTL
		cSLote	:= (cAlias2)->DC_NUMLOTE
		cEndNew	:= (cAlias2)->DC_LOCALIZ
	Else	
		If SC9->(dbSeek(xFilial("SC9")+(cAlias1)->(DC_PEDIDO+DC_ITEM+DC_SEQ+DC_PRODUTO)))
		            
			//---------------------------------------------------------------------------
			// Apaga empenho do numero de serie sugerido e atualiza os saldos
			//---------------------------------------------------------------------------
			// Deleta empenho da tabela SDC	
			SDC->(dbGoto((cAlias1)->REG))
			RecLock("SDC")
			SDC->(dbDelete())
			MsUnlock()

			// Atualiza empenhos da tabela SB8
			If lRastro
				cSeek := xFilial("SB8")+(cAlias1)->(DC_PRODUTO+DC_LOCAL+DC_LOTECTL+If(Rastro( (cAlias1)->(DC_PRODUTO) , "S"), DC_NUMLOTE, "") )
				nQuant := (cAlias1)->DC_QUANT
				nQuant2 := (cAlias1)->DC_QTSEGUM
				SB8->(dbSetOrder(3))
				If SB8->(dbSeek(cSeek))
					If Rastro((cAlias1)->(DC_PRODUTO), "S")
						SB8->( GravaB8Emp("-",nQuant,"F",.T.,nQuant2) )
					Else 
						Do While SB8->(!Eof() .And. B8_FILIAL+B8_PRODUTO+B8_LOCAL+B8_LOTECTL == cSeek) .And. nQuant > 0
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Baixa o empenho que conseguir neste lote   ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							nBaixa := Min(SB8->B8_EMPENHO,nQuant)
							nBaixa2:= Min(SB8->B8_EMPENH2,nQuant2)
							nQuant -= nBaixa
							nQuant2 -= nBaixa2
							SB8->(GravaB8Emp("-",nBaixa,"F",.T.,nBaixa2))
							SB8->(dbSkip())
						EndDo
					EndIf
				EndIf	
	        EndIf
	        
			// Atualiza empenhos da tabela SBF
			SBF->(dbSetOrder(4))
			If SBF->(dbSeek(xFilial("SBF")+(cAlias1)->(DC_PRODUTO+DC_NUMSERIE)))
				SBF->(GravaBFEmp("-",1,"F",.T.,(cAlias1)->DC_QTSEGUM))
			EndIf	
			
			// Atualiza empenhos da tabela SB2
			SB2->(dbSetOrder(1))
			If SB2->(dbSeek(xFilial("SB2")+(cAlias1)->(DC_PRODUTO+DC_LOCAL)))
				SB2->(GravaB2Emp("-",1,"F",.T.,(cAlias1)->DC_QTSEGUM))
			EndIf	
	
			//---------------------------------------------------------------------------
			// Grava empenho do numero de serie lido para o pedido de vendas
			//---------------------------------------------------------------------------
			SBF->(dbSetOrder(4))
			SBF->(dbSeek(xFilial("SBF")+(cAlias1)->(DC_PRODUTO)+cNumSer))

			// Atualiza a liberação do pedido de vendas quando produto controlar lote e for diferente do lote sugerido
			If lRastro .And. SBF->(BF_LOTECTL+BF_NUMLOTE) # (cAlias1)->(DC_LOTECTL+DC_NUMLOTE)
				AtuLibPV(@cSequen,"SBF","BF_LOTECTL","BF_NUMLOTE")
			EndIf
			
			SBF->(GravaEmp(BF_PRODUTO,;  //-- 01.C¢digo do Produto
				BF_LOCAL,;    	//-- 02.Local
				BF_QUANT,;   	//-- 03.Quantidade
				BF_QTSEGUM,;  //-- 04.Quantidade
				BF_LOTECTL,;  //-- 05.Lote
				BF_NUMLOTE,;  //-- 06.SubLote
				BF_LOCALIZ,;  //-- 07.Localiza‡Æo
				BF_NUMSERIE,; //-- 08.Numero de S‚rie
				Nil,;         	//-- 09.OP
				cSequen,;        	//-- 10.Seq. do Empenho/Libera‡Æo do PV (Pedido de Venda)
				(cAlias1)->DC_PEDIDO,;  	//-- 11.PV
				(cAlias1)->DC_ITEM,;     	//-- 12.Item do PV
				'SC6',;       	//-- 13.Origem do Empenho
				Nil,;        	//-- 14.OP Original
				Nil,;			//-- 15.Data da Entrega do Empenho
				NIL,;			//-- 16.Array para Travamento de arquivos
				.F.,;     	   	//-- 17.Estorna Empenho?
				.F.,;         	//-- 18.? chamada da Proje‡Æo de Estoques?
				.T.,;         	//-- 19.Empenha no SB2?
				.F.,;         	//-- 20.Grava SD4?
				.T.,;         	//-- 21.Considera Lotes Vencidos?
				.T.,;         //-- 22.Empenha no SB8/SBF?
				.T.))         //-- 23.Cria SDC?
				
				// Guarda os dados do registro lido
				cLote	:= SBF->BF_LOTECTL
				cSLote	:= SBF->BF_NUMLOTE
				cEndNew	:= SBF->BF_LOCALIZ
		EndIf		
	EndIf
	
	End Transaction
EndIf	

RestArea(aSvAlias)
RestArea(aSvSC5)
RestArea(aSvSC6)
RestArea(aSvSC9)
RestArea(aSvCB8)
RestArea(aSvSB7)
RestArea(aSvCB9)
Return

// -------------------------------------------------------------------------------------
/*/{Protheus.doc} AtuLibPV
Atualiza a liberação do pedido de vendas

@param: cSequen - Sequencia do item da liberação
		 cArqTRB - Alias do arquivo que contem os dados do item de troca do numero de serie
		 cCPOlote - Coluna do arquivo que contem o dado do Lote
		 cCPONLote - Coluna do arquivo que contem o dado do SubLote 		 

@author: Aecio Ferreira Gomes
@since: 25/09/2013
@Obs: ACDV166
/*/
// -------------------------------------------------------------------------------------
Static Function AtuLibPV(cSequen, cArqTRB, cCPOLote, cCPONLote)
Local aArea		:= GetArea() 
Local aCampos	:= {}
Local aDados 	:= {}
Local nX		:= 0
Local cChave	:= ""
Local cProduto	:= SC9->C9_PRODUTO

cSequen := SC9->C9_SEQUEN
cChave	:= SC9->(xFilial("SC9")+C9_PEDIDO+C9_ITEM)

aCampos := SC9->(dbStruct())
For nX := 1 To Len(aCampos)
	AADD(aDados,{aCampos[nX,1], SC9->&(aCampos[nX,1])}) 
Next nX

If SC9->C9_QTDLIB > 1
	Reclock("SC9",.F.)
	SC9->C9_QTDLIB -= 1
	MsUnlock()
Else		
	Reclock("SC9",.F.)
	SC9->(dbdelete())
	MsUnlock()
EndIf

// Recupera a proxima sequencia livre
While SC9->(dbSeek(cChave+cSequen+cProduto))
	cSequen := Soma1(SC9->C9_SEQUEN)
End	

RecLock("SC9",.T.)
For nX:= 1 To Len(aDados)
	Do Case 
	Case aDados[nX,1] == "C9_LOTECTL"
		&(aDados[nX,1]) := (cArqTRB)->&(cCPOLote)
	Case aDados[nX,1] == "C9_NUMLOTE"
		&(aDados[nX,1]) := (cArqTRB)->&(cCPONLote)
	Case aDados[nX,1] $ "C9_SEQUEN"
		&(aDados[nX,1]) := cSequen
	Case aDados[nX,1] == "C9_QTDLIB"
		&(aDados[nX,1]) := 1
	OtherWise
		&(aDados[nX,1]) := aDados[nX,2]
	EndCase
Next nX	
MsUnlock()

RestArea(aArea)
Return

// -------------------------------------------------------------------------------------
/*/{Protheus.doc} v166TcLote
Efetua a troca dos lotes na liberacao do pedido de vendas.

@param: cOrdSep - Numero da ordem de separacao

@author: Anieli Rodrigues
@since: 15/12/2013
@Obs: ACDV166
/*/
// -------------------------------------------------------------------------------------

User Function v166TcLote(cOrdSep)
                                         
Local aAreaCB7 		:= CB7->(GetArea()) 
Local aAreaCB8 		:= CB8->(GetArea()) 
Local aAreaCB9 		:= CB9->(GetArea())  
Local aAreaSC6 		:= SC6->(GetArea())  
Local aAreaSC9 		:= SC9->(GetArea())  
Local aEmpPronto 	:= {}
Local aItensTrc 	:= {}
Local lLoteSug 		:= .F. 
Local nQtdSep		:= 0
Local nX			:= 0
Local nPos			:= 0 
Local nSaldoLote 	:= 0

CB9->(DbSetOrder(1))
SC6->(DbSetOrder(1))
CB7->(DbSetOrder(1))
CB7->(MsSeek(xFilial("CB7")+cOrdSep))
CB9->(MsSeek(xFilial("CB9")+cOrdSep))
SC6->(MsSeek(xFilial("SC6")+CB7->CB7_PEDIDO) ) //SC6->(MsSeek(xFilial("SC6")+CB9->CB9_PEDIDO+CB9->CB9_ITESEP))

aEmpPronto := LoadEmpEst(.F.)

CB9->(MsSeek(xFilial("CB9")+cOrdSep))
SC6->(MsSeek(xFilial("SC6")+CB9->CB9_PEDIDO+CB9->CB9_ITESEP))

While !CB9->(Eof()) .And. CB9->CB9_ORDSEP == cOrdSep
	If CB9->CB9_LOTECT != CB9->CB9_LOTSUG
		nPos := aScan (aItensTrc,{|x| x[1]+x[2]+x[3]+x[5] == CB9->CB9_PEDIDO+CB9->CB9_ITESEP+CB9->CB9_SEQUEN+CB9->CB9_LOTECT})
	 	If nPos == 0 
	 		aAdd(aItensTrc, {CB9->CB9_PEDIDO, CB9->CB9_ITESEP, CB9->CB9_SEQUEN, CB9->CB9_QTESEP, CB9->CB9_LOTECT, CB9->CB9_NUMLOTE,CB9->CB9_PROD, CB9->CB9_LOCAL})
	 		nQtdSep += CB9->CB9_QTESEP
	 	Else 
	 		aItensTrc[nPos][4] 	+= CB9->CB9_QTESEP
	 		nQtdSep 			+= CB9->CB9_QTESEP
	 	EndIf                                                                                                             	
	 	CB9->(DbSkip())  
	Else 
		CB9->(DbSkip())
	EndIf
EndDo

SC9->(DbSetOrder(1))

For nx := 1 to Len(aItensTrc) 
	nSaldoLote := SaldoLote(aItensTrc[nX][7],aItensTrc[nX][8],aItensTrc[nX][5],aItensTrc[nX][6],,,,dDataBase,,)
	If nSaldoLote < aItensTrc[nX][4]
		VtAlert(STR0130 + Alltrim(aItensTrc[nX][5]) + STR0131 ,STR0014) //"Saldo do lote insuficiente. Sera utilizado o lote original da liberacao do pedido"
		lLoteSug := .T.
		Exit
	EndIf
	If !lLoteSug .And. SC9->(MsSeek(xFilial("SC9")+aItensTrc[nX][1]+aItensTrc[nX][2]+aItensTrc[nX][3]))
		SC9->(a460Estorna())
	EndIf
Next nX
         
If !lLoteSug .And. Len(aItensTrc) > 0 
	MaLibDoFat(SC6->(Recno()),nQtdSep,.T.,.T.,.F.,.F.,.F.,.F.,NIL,{||SC9->C9_ORDSEP := cOrdSep},aEmpPronto,.T.)
EndIf

RestArea(aAreaCB7)
RestArea(aAreaCB8)
RestArea(aAreaCB9)
RestArea(aAreaSC6)
RestArea(aAreaSC9)

Return

// -------------------------------------------------------------------------------------
/*/{Protheus.doc} A166AvLb 
Realiza a avaliação da liberação/estorno

@param: aEmp - Relação de Empenho
@param: aItensDiverg - Relação de Itens com Divergência

@author: Robson Sales
@since: 03/01/2014
@Obs: ACDV166
/*/
// -------------------------------------------------------------------------------------
User Function A166AvLb(aEmp,aItensDiverg)

Local nX

SC9->(DbSetOrder(1))

For nX := 1 to len(aItensDiverg)
	SC9->(DbSeek(xFilial("SC9")+aItensDiverg[nX][1]+aItensDiverg[nX][2]+aItensDiverg[nX][8])) //C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO
	SC9->(a460Estorna())	 //estorna o que estava liberado no sdc e sc9
Next

If !Empty(aItensDiverg)
	// NAO LIBERA CREDITO NEM ESTOQUE...ITEM COM DIVERGENCIA APONTADA (MV_DIVERPV)
	MaLibDoFat(SC6->(Recno()),0,.F.,.F.,.F.,.F.,	.F.,.F.,	NIL,{||SC9->C9_ORDSEP := Space(TamSx3("C9_ORDSEP")[1])},aEmp,.T.)
Else
	// LIBERA NOVAMENTE COM OS NOVOS LOTES
	MaLibDoFat(SC6->(Recno()),nQtdLib,.T.,.T.,.F.,.F.,	.F.,.F.,	NIL,{||SC9->C9_ORDSEP := cOrdSep},aEmp,.T.)
EndIf

Return

// -------------------------------------------------------------------------------------
/*/{Protheus.doc} A166RetEti1
Retorno o codigo da etiqueta interna (CB0_CODETI) ou do cliente (CB0_CODET2)
dependendo do cID passado. 

@param: cID - Numero da etiqueta

@author: Robson Sales
@since: 07/05/2014
@Obs: ACDV166
/*/
// -------------------------------------------------------------------------------------
User Function A166RetEti(cID)

Local cEtiqueta := ""
Local aAreaCB0 := CB0->(GetArea())

If Len(Alltrim(cID)) <=  TamSx3("CB0_CODETI")[1]
	CB0->(DbSetOrder(1))
	CB0->(MsSeek(xFilial("CB0")+Padr(cID,TamSx3("CB0_CODETI")[1])))
	cEtiqueta := CB0->CB0_CODET2
ElseIf Len(Alltrim(cID)) ==  TamSx3("CB0_CODET2")[1]-1   // Codigo Interno  pelo codigo do cliente
	CB0->(DbSetOrder(2))
	CB0->(MsSeek(xFilial("CB0")+Padr(cID,TamSx3("CB0_CODET2")[1])))
	cEtiqueta := CB0->CB0_CODETI
EndIf

RestArea(aAreaCB0)

Return cEtiqueta
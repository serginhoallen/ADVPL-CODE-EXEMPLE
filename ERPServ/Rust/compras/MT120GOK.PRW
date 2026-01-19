#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#include "topconn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MT120GOK ºAutor  ³Cesar Chena         º Data ³  10/06/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de Entrada na inclusao de Ped.Compras                º±±
±±º          ³ para inclusao de dados adicionais                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MT120GOK()
                                         
oDlg     := NIL                   
_cObserv := ""	//Descricao do memo	
aArea    := GetArea() 
cAlias   := Alias()
nOrder   := Indexord()
nRecno   := Recno()
lRet     := .T.

If INCLUI

//	If val(SC1->C1_ITEM)>1     
//		Return(NIL)
//    Endif

	_cNumPed  := CA120NUM            // Numero do PC
//	_cProjeto := space(50)           // Cliente/Projeto
//	_cLocentr := space(50)           // Local de Entrega
//	_dDtEntOb := Ctod("")     	     // Data de Entrega dos Produtos na Obra
//	_cTipVend := space(7)            // Tipo da Venda (1=Rust,2=Resinar)
//	_aTipVend := {"Rust","Resinar"}  // Tipo da Venda (1=Rust,2=Resinar)
//	_cTransp  := space(50)           // Transportadora
//	_cTipoSC  := ""                  // Tipo da SC (T=Total,P=Parcial,A=Adicional)
//	_aTipoSC  := {"Total","Parcial","Adicional"}           // Tipo da SC (T=Total,P=Parcial,A=Adicional)
	cTitulo   := OemToAnsi("Dados Adicionais do Pedido de Compras")

	//Criacao da interface

	DEFINE DIALOG oDlg FROM 110,120 TO 400,790 TITLE cTitulo OF oDlg PIXEL
	//	@ 005,010 TO 080,150 LABEL "" OF oDlg PIXEL
	
//	@ 110,120 To 550,790 Dialog oDlg Title OemToAnsi("Dados Adicionais do Pedido de Compra")
	
	@ 005,005 To 140,330 Title OemToAnsi("Informe a observação para o Pedido de Compras:")
	
	@ 020,015 Say OemToAnsi("Ped.compra número:")   Size 70,8 PIXEL
	@ 020,070 Say _cNumPed   Size 35,8  PIXEL
/*	
	@ 035,015 Say OemToAnsi("Projeto/obra:")     Size 70,8  PIXEL
	@ 034,070 Get _cProjeto  Size 180,10  PIXEL Picture "@!"
	
	@ 050,015 Say OemToAnsi("Local de entrega:") Size 70,8  PIXEL
	@ 049,070 Get _cLocentr  Size 180,10  PIXEL Picture "@!"
	
	@ 065,015 Say OemToAnsi("Data de entrega:") Size 75,8  PIXEL
	@ 064,070 Get _dDtEntOb  Size 76,10  PIXEL Picture "@D"
   	
	@ 080,015 Say OemToAnsi("Empresa vendedora:") Size 75,8  PIXEL
	@ 079,070 ComboBox _cTipVend Items _aTipVend Size 80,08 PIXEL

	@ 095,015 Say OemToAnsi("Transportadora:") Size 70,8 PIXEL
	@ 094,070 Get _cTransp  Size 180,10  PIXEL Picture "@!"

	@ 110,015 Say OemToAnsi("Tipo de solicitação:") Size 75,8  PIXEL
	@ 109,070 ComboBox _cTipoSC Items _aTipoSC Size 80,08 PIXEL
*/
	@ 035,015 Say OemToAnsi("Observações:") Size 55,8 PIXEL
	@ 034,070 GET _oObserv VAR _cObserv OF oDlg MEMO SIZE 250,70 Pixel

	// Botoes
	@ 120,255 BmpButton Type 1 Action (GravaSZ7(),SZ7Sai())
	@ 120,290 BmpButton Type 2 Action (SZ7Sai())

	// Ativa Dialog
	Activate Dialog oDlg Centered

Elseif ALTERA

	_cNumPed  := SC7->C7_NUM         // Numero do PC

	DbSelectArea("SZ7")
	DbSetOrder(1)
	IF dbseek(xfilial("SZ7")+_cNumPed)

		_cObserv  := MSMM(SZ7->Z7_OBSERV,,,,3)    // Observacao	
	
		cTitulo   := OemToAnsi("Dados Adicionais do Pedido de Compras")
	
		//Criacao da interface
	
		DEFINE DIALOG oDlg FROM 110,120 TO 400,790 TITLE cTitulo OF oDlg PIXEL
		
		@ 005,005 To 0140,330 Title OemToAnsi("Informe a observação para o Pedido de Compras:")
		
		@ 020,015 Say OemToAnsi("Ped.compra número:")   Size 70,8 PIXEL
		@ 020,070 Say _cNumPed   Size 35,8  PIXEL
		@ 035,015 Say OemToAnsi("Observações:") Size 55,8 PIXEL
		@ 034,070 GET _oObserv VAR _cObserv OF oDlg MEMO SIZE 250,70 Pixel
	
		// Botoes
		@ 120,255 BmpButton Type 1 Action (GravaSZ7(),SZ7Sai())
		@ 120,290 BmpButton Type 2 Action (SZ7Sai())

		// Ativa Dialog
		Activate Dialog oDlg Centered
		

	Else  // inclui observacao caso ainda nao tenha sido digitada na inclusao do pedido
	
		
		_cNumPed  := SC7->C7_NUM //CA120NUM            // Numero do PC
		cTitulo   := OemToAnsi("Dados Adicionais do Pedido de Compras")

		//Criacao da interface

		DEFINE DIALOG oDlg FROM 110,120 TO 400,790 TITLE cTitulo OF oDlg PIXEL
	
		@ 005,005 To 140,330 Title OemToAnsi("Informe a observação para o Pedido de Compras:")
	
		@ 020,015 Say OemToAnsi("Ped.compra número:")   Size 70,8 PIXEL
		@ 020,070 Say _cNumPed   Size 35,8  PIXEL
		@ 035,015 Say OemToAnsi("Observações:") Size 55,8 PIXEL
		@ 034,070 GET _oObserv VAR _cObserv OF oDlg MEMO SIZE 250,70 Pixel

		// Botoes
		@ 120,255 BmpButton Type 1 Action (GravaSZ7(),SZ7Sai())
		@ 120,290 BmpButton Type 2 Action (SZ7Sai())

		// Ativa Dialog
		Activate Dialog oDlg Centered

	Endif

Elseif !INCLUI .AND. !ALTERA

	_cNumPed  := SC7->C7_NUM  // Numero do PC

	DbSelectArea("SZ7")
	IF dbseek(xfilial("SZ7")+_cNumPed)

		//msgstop("Exclui "+SC1->C1_NUM)

		RECLOCK("SZ7",.F.)
		// DELETA OBSERVACAO MEMO
		SZ7->(dbDelete())
		MSMM(_cNumPed,,,,2)
		MSUNLOCK()
	endif

Endif

Return(NIL)


Static Function GravaSZ7

DBSELECTAREA("SZ7")
DBSETORDER(1)
If INCLUI
	IF !dbseek(xfilial("SZ7")+_cNumPed)
		RECLOCK("SZ7",.t.)
		SZ7->Z7_FILIAL  := xFilial("SZ7")
		SZ7->Z7_NUMPED  := _cNumPed
		MSMM(_cNumPed,,,_cObserv,1,,,"SZ7","Z7_OBSERV")                     
		MSUNLOCK()
	endif
ElseIf ALTERA
	IF dbseek(xfilial("SZ7")+_cNumPed)
		RECLOCK("SZ7",.F.)   
		MSMM(_cNumPed,,,_cObserv,1,,,"SZ7","Z7_OBSERV")
		MSUNLOCK()
	Else
		RECLOCK("SZ7",.t.)
		SZ7->Z7_FILIAL  := xFilial("SZ7")
		SZ7->Z7_NUMPED  := _cNumPed
		MSMM(_cNumPed,,,_cObserv,1,,,"SZ7","Z7_OBSERV")                     
		MSUNLOCK()
	endif
endif

Return

Static Function SZ7Sai
                 
Close(oDlg)                        
RestArea(aArea)
Dbselectarea(cAlias)
Dbsetorder(nOrder)
Dbgoto(nRecno)
                 
Return(NIL)

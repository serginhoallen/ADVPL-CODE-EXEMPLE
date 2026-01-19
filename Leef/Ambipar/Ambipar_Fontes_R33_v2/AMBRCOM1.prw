#INCLUDE "rwmake.ch"
#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"
#INCLUDE "TBICONN.CH" 

/*
* Funcao			: AMBRCOM1 
* Autor				: DANIEL TORNISIELO
* Data				: 02/03/2016
* Descrição			: Relatório de Pedido de Compra
* Observacoes		: 
*/                 
User Function AMBRCOM1()
	Local 	cPerg		:= 	'AMBRCOM1'

	Private cMyEmpr 	:= 	"00"
	Private cMyFil 		:= 	"02022"
	Private lIsBlind	:=	IsBlind() .or. Type("__LocalDriver") == "U"

	If	lIsBlind
		Prepare Environment Empresa cMyEmpr Filial cMyFil

		SetModulo("SIGACOM","COM")

		ConOut("                                       ")
		ConOut("----------- Iniciando o Job -----------")
		ConOut("                                       ")
		ConOut(DtoC(Date()))
		ConOut(Time())
		ConOut("AMBRCOM1 - Relatório de Pedidos de Compras")

		fRoda()

		ConOut("                                       ")
		ConOut("----------- Finalizar o Job -----------")
		ConOut("                                       ")

		Reset Environment
	Else
		Processa( { || CursorWait() , fRoda() , CursorArrow() } , "Montando Relatório")  	
	EndIf
RETURN()

//+-------------------------------------------
//|Função: fRoda
//+-------------------------------------------
Static Function fRoda()	
	U_COMAZ001(lIsBlind)
RETURN()


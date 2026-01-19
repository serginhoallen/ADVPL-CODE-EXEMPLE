#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "topconn.ch"
#INCLUDE "TBICONN.CH"
#INCLUDE "rwmake.ch"

/*/{Protheus.doc} AMBRCOM3
ROTINA PARA AUTOMATIZAR O ENVIO DE E-MAILS DE APROVAÇÃO/REJEIÇÃO DE PEDIDOS DE COMPRA PARA ALIVIAR TEMPO DE APROVAÇÃO NA MATA094


@type 		function
@author 	wanderson.torrezan
@since 		17/04/2019

@obs		Atualização 2020.12.28. Eurai Rapelli - #64801 - E-mail de aprovacoes repetitivos (No 20201218556082)
/*/
User function AMBRCOM3( aRPCJob )
	Local nHdlLock		:= 00
	Local nStep			:= 01
	Local nSleep		:= 5000
	Local cSemaforo		:= "\semaforo\AMBRCOM3.LCK"
	Local bError 		:= ErrorBlock( { |e| Conout( e:ErrorStack ), Break(e) } )

	Private cMyEmpr 	:= 	"00"
	Private cMyFil 		:= 	"02022"
	Private lIsBlind	:=	IsBlind() .or. Type("__LocalDriver") == "U"


	



	Begin Sequence

		Do While ( nHdlLock := FCreate(cSemaforo) ) < 0	//Atualização 2018.07.12. Eurai Rapelli - Estorna itens liberados
			Sleep(nSleep)
			nStep++
			If nStep > 10
				MsgInfo('[AMBRCOM3]Em execução','AMBRCOM3')
				Break
			Endif
		EndDo


		If lIsBlind


			Prepare Environment Empresa cMyEmpr Filial cMyFil

			SetModulo("SIGACOM","COM")

			ConOut("                                       ")
			ConOut("----------- Iniciando o Job -----------")
			ConOut("                                       ")
			ConOut(DtoC(Date()))
			ConOut(Time())
			ConOut("AMBRCOM3 - E-mail aprovação/rejeição Pedidos de Compras")

			fRoda()

			ConOut("                                       ")
			ConOut("----------- Finalizar o Job -----------")
			ConOut("                                       ")

			Reset Environment
		Else
			Processa( { || CursorWait() , fRoda() , CursorArrow() } , "Montando Relatório")
		EndIf


		ErrorBlock(bError)


	End Sequence

	If nHdlLock > 0
		FClose( nHdlLock )
		FErase( cSemaforo )
	Endif

Return( Nil )

//+-------------------------------------------
//|Função: fRoda
//+-------------------------------------------
Static Function fRoda()
	U_COMAZ004(lIsBlind)
Return( Nil )



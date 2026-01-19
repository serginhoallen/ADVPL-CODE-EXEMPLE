#include "rwmake.ch"                                         

* ----------------------------------------------------------------- *
* Programa..: EV_VLRURAL.PRW                                        *
* Autora....: Maira                                                 *
* Data......: Dezembro, 2008                                        *
* Nota......: Altera o Valor da Passagem Rural                      *
* Uso.......: Stadtbus                                              *
* ----------------------------------------------------------------- *

/*/{Protheus.doc} EV_VLRURAL
Altera o Valor da Passagem Rural
@author Stadtbus
@since 01/12/2008
@version 1.0
@table SX6,SM0
/*/
User Function EV_VLRURAL()

Private _sPermis  := Upper(GETMV("ML_VLDPASS"))

If Upper(Alltrim(cUserName)) $ _sPermis
	If cNumEmp <> "01010109"
		Private _nVlRur0  := GETMV("EV_VLRUR0")
		Private _nVlRur30 := GETMV("EV_VLRUR30")
		Private _nVlNew0  := 0
		Private _nVlNew30 := 0
		@ 150, 050 TO 300, 300 DIALOG oDlg1 TITLE "Onibus Rural"
		@ 005, 005 Say "Passagem ate 30 km atual R$ "
		@ 005, 075 GET _nVlRur0  Picture "999,999.999" SIZE 40,15
		@ 015, 005 Say "Passagem ate 30 km novo R$ "
		@ 015, 075 GET _nVlNew0  Picture "999,999.999" SIZE 40,15
		@ 025, 005 Say "Passagem acima 30 km atual R$ "
		@ 025, 075 GET _nVlRur30 Picture "999,999.999" SIZE 40,15
		@ 035, 005 Say "Passagem acima 30 km novo R$ "
		@ 035, 075 GET _nVlNew30 Picture "999,999.999" SIZE 40,15
		@ 055, 095 BMPBUTTON TYPE 1 ACTION Close(oDlg1)
		ACTIVATE DIALOG oDlg1 CENTERED
		
		if msgbox("Confirma dados ?","Atencao!","YESNO")
		
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Grava                ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
			dbselectarea("SX6")
			dbsetorder(1)
			dbGoTop()
			//if dbseek(SM0->M0_CODFIL+"EV_VLRUR0")
			While !EOF("SX6")
				If SM0->M0_CODFIL	=	SX6->X6_FIL	.AND.	"EV_VLRUR0 "	=	SX6->X6_VAR
					RecLock("SX6",.F.)
						SX6->X6_CONTEUD := alltrim(str(_nVlNew0))
					Msunlock()
				Endif
				dbSelectArea("SX6")
				dbSkip()
			EndDo
				
			dbGoTop()
			//if dbseek(SM0->M0_CODFIL+"EV_VLRUR30")
			While !EOF("SX6")
				If SM0->M0_CODFIL	=	SX6->X6_FIL	.AND.	"EV_VLRUR30"	=	SX6->X6_VAR
					RecLock("SX6",.F.)
						SX6->X6_CONTEUD := alltrim(str(_nVlNew30))
					Msunlock()
				Endif
				dbSelectArea("SX6")
				dbSkip()
			EndDo
		endif
	Else
		Private _nVlT0a	:= GETMV("GT_LJ00000")
		Private _nVlT1a	:= GETMV("GT_LJ00001")
		Private _nVlT2a	:= GETMV("GT_LJ00002")
		Private _nVlT3a	:= GETMV("GT_LJ00003")
		Private _nVlT4a	:= GETMV("GT_LJ00004")
		Private _nVlT0n	:= 0
		Private _nVlT1n	:= 0
		Private _nVlT2n	:= 0
		Private _nVlT3n	:= 0
		Private _nVlT4n	:= 0
		@ 150, 050 TO 440, 400 DIALOG oDlg1 TITLE "Valor por Seção"
		@ 005, 005 Say "Passag. T. unico atual R$ "
		@ 005, 082 Say _nVlT0a  Picture "999,999.999" SIZE 40,15
		@ 015, 005 Say "Passag. T. unico novo R$ "
		@ 015, 075 GET _nVlT0n  Picture "999,999.999" SIZE 40,15
		@ 029, 005 Say "Passagem Trecho1 atual R$ "
		@ 029, 082 Say _nVlT1a  Picture "999,999.999" SIZE 40,15
		@ 039, 005 Say "Passagem Trecho1 novo R$ "
		@ 039, 075 GET _nVlT1n  Picture "999,999.999" SIZE 40,15
		@ 053, 005 Say "Passagem Trecho2 atual R$ "
		@ 053, 082 Say _nVlT2a Picture "999,999.999" SIZE 40,15
		@ 063, 005 Say "Passagem Trecho2 novo R$ "
		@ 063, 075 GET _nVlT2n Picture "999,999.999" SIZE 40,15
		@ 077, 005 Say "Passagem Trecho3 atual R$ "
		@ 077, 082 Say _nVlT3a Picture "999,999.999" SIZE 40,15
		@ 087, 005 Say "Passagem Trecho3 novo R$ "
		@ 087, 075 GET _nVlT3n Picture "999,999.999" SIZE 40,15
		@ 101, 005 Say "Passagem Trecho4 atual R$ "
		@ 101, 082 Say _nVlT4a Picture "999,999.999" SIZE 40,15
		@ 111, 005 Say "Passagem Trecho4 novo R$ "
		@ 111, 075 GET _nVlT4n Picture "999,999.999" SIZE 40,15
		@ 132, 150 BMPBUTTON TYPE 1 ACTION Close(oDlg1)
		ACTIVATE DIALOG oDlg1 CENTERED
		
		if msgbox("Confirma dados ?","Atencao!","YESNO")

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			dbselectarea("SX6")
			dbsetorder(1)
			dbGoTop()
			//if dbseek(SM0->M0_CODFIL+"GT_LJ00000")
			While !EOF("SX6")
				If SM0->M0_CODFIL	=	SX6->X6_FIL	.AND.	"GT_LJ00000"	=	SX6->X6_VAR
					RecLock("SX6",.F.)
						SX6->X6_CONTEUD := alltrim(str(_nVlT0n))
					Msunlock()
				Endif
				dbSelectArea("SX6")
				dbSkip()
			EndDo

			//endif
			dbGoTop()
			//if dbseek(SM0->M0_CODFIL+"GT_LJ00001")
			While !EOF("SX6")
				If SM0->M0_CODFIL	=	SX6->X6_FIL	.AND.	"GT_LJ00001"	=	SX6->X6_VAR
					RecLock("SX6",.F.)
						SX6->X6_CONTEUD := alltrim(str(_nVlT1n))
					Msunlock()
				Endif
				dbSelectArea("SX6")
				dbSkip()
			EndDo
			//endif
			dbGoTop()
			//if dbseek(SM0->M0_CODFIL+"GT_LJ00002")
			While !EOF("SX6")
				If SM0->M0_CODFIL	=	SX6->X6_FIL	.AND.	"GT_LJ00002"	=	SX6->X6_VAR
					RecLock("SX6",.F.)
						SX6->X6_CONTEUD := alltrim(str(_nVlT2n))
					Msunlock()
				Endif
				dbSelectArea("SX6")
				dbSkip()
			EndDo
			//endif
			dbGoTop()
			//if dbseek(SM0->M0_CODFIL+"GT_LJ00003")
			While !EOF("SX6")
				If SM0->M0_CODFIL	=	SX6->X6_FIL	.AND.	"GT_LJ00003"	=	SX6->X6_VAR
					RecLock("SX6",.F.)
						SX6->X6_CONTEUD := alltrim(str(_nVlT3n))
					Msunlock()
				Endif
				dbSelectArea("SX6")
				dbSkip()
			EndDo
			//endif
			dbGoTop()
			//if dbseek(SM0->M0_CODFIL+"GT_LJ00004")
			While !EOF("SX6")
				If SM0->M0_CODFIL	=	SX6->X6_FIL	.AND.	"GT_LJ00004"	=	SX6->X6_VAR
					RecLock("SX6",.F.)
						SX6->X6_CONTEUD := alltrim(str(_nVlT4n))
					Msunlock()
				Endif
				dbSelectArea("SX6")
				dbSkip()
			EndDo
			//endif
		endif
	EndIf
Else

	msgAlert(	"Seu usuário não possui privilégios suficientes para  "	+	chr(10)+chr(13)	+	;
				"acessar esta informação. Entre em contato com o res- "	+	chr(10)+chr(13)	+	;
				"ponsável para executar esta ação."	)

EndIf

Return

#include "rwmake.ch"

* ----------------------------------------------------------------- *
* Programa..: EV_VLRURC.PRW                                         *
* Autora....: Maira                                                 *
* Data......: Agosto, 2010                                          *
* Nota......: Altera o Valor da Passagem para Urcamp                *
* Uso.......: Stadtbus                                              *
* ----------------------------------------------------------------- *

/*/{Protheus.doc} EV_VLURC
(long_description)
@author Stadtbus
@since 01/08/2010
@version 1.0
@table SX6,SM0 
/*/User Function EV_VLURC()

Local _nVlPEURC := GETMV("EV_VLPEURC")
Local _nVlVTURC := GETMV("EV_VLVTURC")
Local _nVlNewPE := 0
Local _nVlNewVT := 0

Private _sPermis  := Upper(GETMV("ML_VLDPASS"))

If Upper(Alltrim(cUserName)) $ _sPermis
	@ 150, 050 TO 300, 300 DIALOG oDlg1 TITLE "Onibus Urcamp"
	@ 005, 005 Say "Passagem Escolar atual     R$ "
	@ 005, 095 GET _nVlPEURC Picture "999,999.999" SIZE 40,15
	@ 015, 005 Say "Passagem Escolar novo      R$ "
	@ 015, 095 GET _nVlNewPE Picture "999,999.999" SIZE 40,15
	@ 025, 005 Say "Passagem Vale Transp atual R$ "
	@ 025, 095 GET _nVlVTURC Picture "999,999.999" SIZE 40,15
	@ 035, 005 Say "Passagem Vale Transp novo  R$ "
	@ 035, 095 GET _nVlNewVT Picture "999,999.999" SIZE 40,15
	@ 055, 095 BMPBUTTON TYPE 1 ACTION Close(oDlg1)
	ACTIVATE DIALOG oDlg1 CENTERED
	
	if msgbox("Confirma dados ?","Atencao!","YESNO")
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		dbselectarea("SX6")
		dbsetorder(1)
		dbGoTop()
		//if dbseek(SM0->M0_CODFIL+"EV_VLPEURC")
		While !EOF("SX6")
			If SM0->M0_CODFIL	=	SX6->X6_FIL	.AND.	"EV_VLPEURC"	=	SX6->X6_VAR
				RecLock("SX6",.F.)
					SX6->X6_CONTEUD := alltrim(str(_nVlNewPE))
				Msunlock()
			Endif
			dbSelectArea("SX6")
			dbSkip()
		EndDo
		dbGoTop()
		//if dbseek(SM0->M0_CODFIL+"EV_VLVTURC")
		While !EOF("SX6")
			If SM0->M0_CODFIL	=	SX6->X6_FIL	.AND.	"EV_VLVTURC"	=	SX6->X6_VAR
				RecLock("SX6",.F.)
					SX6->X6_CONTEUD := alltrim(str(_nVlNewVT))
				Msunlock()
			EndIf
			dbSelectArea("SX6")
			dbSkip()
		EndDo
	endif
	
Else
	
	msgAlert("Seu usuário não possui privilégios suficientes para  "+chr(10)+chr(13)+;
	"acessar esta informação. Entre em contato com o res- "+chr(10)+chr(13)+;
	"ponsável para executar esta ação." )
	
EndIf

Return

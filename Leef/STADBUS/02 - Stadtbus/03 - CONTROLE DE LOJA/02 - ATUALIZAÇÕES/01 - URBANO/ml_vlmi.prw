#include "rwmake.ch"                                         

/*/{Protheus.doc} ML_VLMI
Altera valor da passagem urbano - microonibus    
@author Stadtbus
@since 01/09/2006
@version 1.0
@table SX6
/*/
User Function ML_VLMI()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_VLMI  ³ Autor ³ Eleandro Casagrande   ³ Data ³ Set/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Altera valor da passagem urbano - microonibus              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Clientes Microsiga                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³08/03/2007³Jose Vergani   ³Criada Validacao por usuario para alteracao ³±±
±±³          ³               ³dos valores dos parametros. Valida os usua- ³±±
±±³          ³               ³rios do parametro ML_VLDPASS                ³±±
±±³          ³               ³                                            ³±±
±±³          ³               ³                                            ³±±
±±³          ³               ³                                            ³±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Local _nVlMi    := GETMV("ML_PASURBM")
Local _nVTMi    := GETMV("EV_VTURBM")
Local _nVlNew   := 0
Local _nVTNew   := 0

Private _sPermis  := Upper(GETMV("ML_VLDPASS"))

If Upper(Alltrim(cUserName)) $ _sPermis
	@ 150, 050 TO 300, 300 DIALOG oDlg1 TITLE "Microonibus Urbano"
	@ 005, 005 Say "Passagem atual R$ "
	@ 005, 075 GET _nVlMi  Picture "999,999.999" SIZE 40,15
	@ 015, 005 Say "Passagem novo R$ "
	@ 015, 075 GET _nVlNew Picture "999,999.999" SIZE 40,15
	@ 025, 005 Say "Vale Transporte atual R$ "
	@ 025, 075 GET _nVTMi  Picture "999,999.999" SIZE 40,15
	@ 035, 005 Say "Vale Transporte novo R$ "
	@ 035, 075 GET _nVTNew Picture "999,999.999" SIZE 40,15
	@ 055, 095 BMPBUTTON TYPE 1 ACTION Close(oDlg1)
	ACTIVATE DIALOG oDlg1 CENTERED
	
	if msgbox("Confirma dados ?","Atencao!","YESNO")
	
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Grava                ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		dbselectarea("SX6")
		dbsetorder(1)
		dbGoTop()
		//if dbseek(SM0->M0_CODFIL+"ML_PASURBM")
		While !EOF("SX6")
			If SM0->M0_CODFIL	=	SX6->X6_FIL	.AND.	"ML_PASURBM"	=	SX6->X6_VAR
				RecLock("SX6",.F.)
				SX6->X6_CONTEUD := alltrim(str(_nVlNew))
				Msunlock()
			Endif
			dbSelectArea("SX6")
			dbSkip()
		EndDo
	   	//if dbseek(SM0->M0_CODFIL+"EV_VTURBM")
		dbGoTop()
		While !EOF("SX6")
			If SM0->M0_CODFIL	=	SX6->X6_FIL	.AND.	"EV_VTURBM"	=	SX6->X6_VAR
				RecLock("SX6",.F.)
				SX6->X6_CONTEUD := alltrim(str(_nVTNew))
				Msunlock()
			Endif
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

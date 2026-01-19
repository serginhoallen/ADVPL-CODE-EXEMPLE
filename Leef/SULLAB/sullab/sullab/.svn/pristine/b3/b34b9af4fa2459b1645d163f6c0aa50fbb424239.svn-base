#INCLUDE "RWMAKE.CH"
#Include "Topconn.ch"
#include "protheus.ch"
/**
* @Programa: M512AGRV
* @Descrição: Ponto de Entrada executado antes da gravação da manutenção.
* É acionado no momento em que o botão de confirmação for selecionado.
*/

User Function M512AGRV()
U_TELAM512()
// RecLock("SF2",.F.)
// SF2->F2_PBRUTO := _nF2_PBRUTO
// SF2->F2_PLIQUI := _nF2_PLIQUI
// MsUnlock("SF2")
Return


User Function TELAM512()
static oNewDialog
Public _nF2_PLIQUI := 0.00
Public _nF2_PBRUTO := 0.00

DEFINE MSDIALOG oNewDialog TITLE "INFORME OS PESOS" FROM 000, 000  TO 300, 300 COLORS 0, 16777215 PIXEL

_nF2_PBRUTO := 0.00
_nF2_PLIQUI := 0.00
_nF2_PBRUTO := SF2->F2_PBRUTO
_nF2_PLIQUI := SF2->F2_PLIQUI

@ 010,010 SAY "Peso Bruto" OF oNewDialog PIXEL SIZE 060,007
@ 010,060 MSGET _nF2_PBRUTO PICTURE PesqPict("SF2","F2_PBRUTO") OF oNewDialog PIXEL SIZE 040,006

@ 012,010 SAY "Peso Liquido" OF oNewDialog PIXEL SIZE 060,006
@ 012,060 MSGET _nF2_PLIQUI PICTURE PesqPict("SF2","F2_PLIQUI") OF oNewDialog PIXEL SIZE 060,006

@ 015, 010 BUTTON "Grava" SIZE 35 ,10 ACTION (Alert("Voce clicou no botao!")) Of oNewDialog PIXEL
// Action(Auxiliar(oDlg,cTexto)) 
@ 015, 054 BUTTON "Voltar" SIZE 35 ,10 ACTION (oNewDialog:End()) Of oNewDialog PIXEL    


ACTIVATE MSDIALOG oNewDialog CENTERED

Return


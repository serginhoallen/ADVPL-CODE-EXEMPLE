#include 'totvs.ch'
#Include 'Protheus.ch'
#INCLUDE 'RWMAKE.CH'
// ---------------------------------------------------------------
// Objetivo..: Observações do Pedido de compra (Chamado 65941)
// Autor.....: LEEF TECNOLOGIA | SÉRGIO SIMÕES
// Data......: 12/06/2023
User function MT120LOK()

Local lValido := .T.
Local lObs    


DBSETORDER(1)
DBSEEK(xFilial("SC7")+M->C7_OBS)
lObs := M->C7_OBS

If EMPTY(lObs)
	Alert("Deve ser preenchido as observações abaixo no Campo: Observações'" +Chr(13) + Chr(10) +Chr(13) + Chr(10) +"Para quê?"+Chr(13) + Chr(10)  + Chr(13) + Chr(10) +"Onde?" +Chr(13) + Chr(10) +Chr(13) + Chr(10) +"O que é?")
	Return .F.
Elseif Len(Alltrim(M->C7_OBS)) <= 16
	alert("Preencha Corretamente cada pergunta")
	Return .F.
EndIf

Return(lValido)

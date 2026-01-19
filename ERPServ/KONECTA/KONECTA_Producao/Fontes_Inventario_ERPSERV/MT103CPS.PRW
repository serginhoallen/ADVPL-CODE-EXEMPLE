#INCLUDE "TOTVS.CH"
User function MT103CPS

Public cNumAct := IIF(INCLUI,Space(Len(SF1->F1_XACT)),SF1->F1_XACT)

@ 60 ,300  SAY "Nr.ACT:" PIXEL SIZE 100 ,9  //Of oDlg  
@ 58 ,325  GET cNumAct PIXEL SIZE 60 ,9  //Of oDlg  

Return ""

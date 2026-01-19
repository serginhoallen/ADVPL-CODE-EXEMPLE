#include "protheus.ch"

User function VDAJUSSC5()
************************

SC5->(DBSetOrder(1))

SC5->(DBSeek(xFilial("SC5")))

While SC5->(!Eof()).and.SC5->C5_FILIAL==xFilial("SC5")
	U_VDVerSC9(SC5->C5_NUM,.T.)
	SC5->(DBSkip())
End

Return	

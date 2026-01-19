#INCLUDE "PROTHEUS.CH"
#include "rwmake.ch"

User Function TMKCBPRO()

Local aButtons := {}	

SetKey(VK_F11,{|| iif(nFolder == 2, U_C2F3FPROD(), .T.) })      
//SetKey(VK_F11,{|| alert(nFolder) })      

Return(aButtons)
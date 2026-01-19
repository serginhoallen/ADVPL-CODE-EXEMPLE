#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/**********************************************************************************
Funcao      : M460ORD
Objetivos   : PE na execução do faturamento a fim de alterar a forma de aglutinar
              os pedidos 
EOB - Logithink - 30/03/2021
***********************************************************************************/ 
User Function M460ORD
Local cOrdPed := PARAMIXB
Local cFilAgl := GetMV("AM_AGLPVNF",,"")	
	
IF !EMPTY(cFilAgl) .AND. ALLTRIM(cFilAnt) $ cFilAgl 
   Pergunte("MT460",.F.)
   IF MV_PAR11==1 // Se Aglutina
      cOrdPed += "+C9_XCONTRA"
   ENDIF
ENDIF
RETURN cOrdPed

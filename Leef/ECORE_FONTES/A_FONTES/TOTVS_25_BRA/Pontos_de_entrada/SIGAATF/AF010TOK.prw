#include "rwmake.ch"
//Ponto de entrada parea rtoina Ativo Fixo - Vanessa Limana LEEF 45961

User function AF010TOK()

Local aArea   := GetArea()
Local lRet    := .T.
Local cSerial := AllTrim(M->N1_NSERIAL)
Local cGrupo  := AllTrim(M->N1_GRUPO)
Local cMensagem := "Informe o numero serial, localizado na aba OUTROS."

If (cGrupo == "0002") .And. Empty(cSerial) 
   Msginfo(cMensagem,"Atenção!")
   lRet := .F. 
Endif

RestArea(aArea)

Return lRet
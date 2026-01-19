#INCLUDE "Protheus.ch"
#DEFINE CRLF chr(13)+chr(10)

User Function A241BUT()
   Local aArea  := GetArea()
   Local aButtons := {}

   Aadd(aButtons , {'CONTAINR',{||U_MT241EMP()}, 'Empenho'})

   RestArea(aArea)

Return(aButtons)

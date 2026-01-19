#include "totvs.ch"

User Function TC450LEG()  

    Local aArea     as Array
    Local aLegCores as Array

    aArea     := GetArea()
    aLegCores := PARAMIXB

    If !Empty(aLegCores)
        aadd(aLegCores,{'BR_LARANJA','Alocar Técnico'})
    EndIf
    
    RestArea(aArea)

Return aLegCores
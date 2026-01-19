#include "totvs.ch"

User Function TC450COR()

    Local aArea     as Array
    Local aNewCores as Array

    aArea     := GetArea()
    aOldCor   := PARAMIXB
    aNewCores := {}

    aadd(aNewCores,{"Empty(AB6_CODTEC) .AND. AB6_STATUS=='A'",'BR_LARANJA'})
    For a := 1 To Len(aOldCor)
        aadd(aNewCores,aOldCor[a])
    Next a

    RestArea(aArea)

Return aNewCores
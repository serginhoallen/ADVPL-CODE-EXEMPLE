#INCLUDE "RWMAKE.CH"
#Include "Protheus.ch"
#include "topconn.ch"

User Function GPM030CO() 

Local lCnt__ := .T.
Local lFerix := .F.
Local lFerix1 :=.F.
Local lFerix2 :=.F.
Local lFerix3 :=.F.
Local lDiaDmx:= .F.
Local lDiaSbx:= .F.

lFerix 	:= !Empty(dFer := fVldDSR(SRA->RA_FILIAL, SRA->RA_MAT, M->RH_DATAINI, 0, "F")) //Feriado
lFerix1 := !Empty(dFer := fVldDSR(SRA->RA_FILIAL, SRA->RA_MAT, (M->RH_DATAINI+1), 0, "F")) //Feriado
lFerix2 := !Empty(dFer := fVldDSR(SRA->RA_FILIAL, SRA->RA_MAT, (M->RH_DATAINI+2), 0, "F")) //Feriado

lDiaDmx	:= If( Alltrim(DiaSemana( M->RH_DATAINI )) == "Domingo", .T., .F.)	//Domingo
lDiaSbx	:= If( Alltrim(DiaSemana( M->RH_DATAINI )) == "Sabado"	, .T., .F.)	//Sabado

If Dow(M->RH_DATAINI) == 6
    lFerix3 := .T.
EndIf

If lFerix .or. lDiaDmx .or. lDiaSbx .or. lFerix1 .or. lFerix2 .or. lFerix3
    lCnt__ := .F.
    FWAlertWarning("Calculo de Ferias nao permitido !", "Aviso !")
EndIf

Return(lCnt__)

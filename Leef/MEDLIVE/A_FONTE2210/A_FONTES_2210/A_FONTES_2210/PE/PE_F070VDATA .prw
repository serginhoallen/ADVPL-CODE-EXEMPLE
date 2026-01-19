#Include 'Protheus.ch'


//Valida dados da baixa de um título a receber
//Paulo Soare
//17/05/2023
User Function F070VDATA ()
    Local lRetorno := .t.
    Local aArea    := FWGetArea()
    Local aAreaSA1 := SA1->(FWGetArea())
    Local cCampo := ReadVar()
    If !IsBlind()
        If cCampo == "NTXMOEDA"
            If   SA1->A1_MTPCOB=='J'
                FWAlertInfo("Cliente em Cobrança Judicial", "F070VDATA")
            EndIf
        EndIf
    EndIf
    FWRestArea(aAreaSA1)
    FWRestArea(aArea)
Return lRetorno

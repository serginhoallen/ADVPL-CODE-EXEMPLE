User Function M410FLDR()
    Local aArea    := FWGetArea()
    Local oSayInfo
    Local cSayInfo := "..."
    Local nAtual
    Local nLinha
    Local oDlgAux
    Local lEncontrou := .F.
    Local cFontPad   := "Tahoma"
    Local oFontPad   := TFont():New(cFontPad, , -14)
    //Busca a tela e os objetos dentro dela
    Private nAtuPvt
    Private oPai       := GetWndDefault()
    Private aControles := oPai:aControls
 
    //Somente se for pedidos do tipo Normal
    If M->C5_TIPO == "N"
 
        //Percorre todos os objetos da tela
        For nAtual := 1 To Len(aControles)
            nAtuPvt := nAtual
 
            //Se for um Objeto, for aba de uma TFolder e o título for Notas Fiscais, busca a dialog vinculada
            If Type("aControles[nAtuPvt]") == "O" .And. Upper(GetClassName(aControles[nAtuPvt])) == "TFOLDERPAGE" .And. Upper(aControles[nAtuPvt]:cTitle) == "NOTA FISCAL"
                oDlgAux := aControles[nAtuPvt]:oWnd
                lEncontrou := .T.
                Exit
            EndIf
        Next
 
        //Se encontrou, aumenta a altura da dialog e exibe um say no final
        If lEncontrou
            cSayInfo := "DIFAL: 55,12" + Alltrim(Posicione("SA1", 1, FWxFilial("SA1") + M->C5_CLIENTE + M->C5_LOJACLI, "A1_EMAIL"))
            oDlgAux:nHeight += 30
            nLinha := (oDlgAux:nHeight/2) - 28
            oSayInfo := TSay():New(nLinha, 003, {|| cSayInfo}, oDlgAux, "", oFontPad,  , , , .T., , , 200, 10, , , , , , .F., , )
        EndIf
    EndIf
 
    FWRestArea(aArea)
Return

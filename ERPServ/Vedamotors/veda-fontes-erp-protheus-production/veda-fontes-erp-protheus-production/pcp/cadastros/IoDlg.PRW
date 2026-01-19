User Function IoDlg()
                                    
Local oDlg,oGet1,oSBtn2
Public cProduto

oDlg := MSDIALOG():Create()
oDlg:cName := "oDlg"
oDlg:cCaption := "Diálogo"
oDlg:nLeft := 0
oDlg:nTop := 0
oDlg:nWidth := 424
oDlg:nHeight := 387
oDlg:lShowHint := .F.
oDlg:lCentered := .F.

oGet1 := TGET():Create(oDlg)
oGet1:cName := "oGet1"
oGet1:cCaption := "oGet1"
oGet1:nLeft := 131
oGet1:nTop := 57
oGet1:nWidth := 121
oGet1:nHeight := 21
oGet1:lShowHint := .F.
oGet1:lReadOnly := .F.
oGet1:Align := 20
oGet1:cVariable := "cProduto"
oGet1:bSetGet := {|u| If(PCount()>0,cProduto:=u,cProduto) }
oGet1:lVisibleControl := .T.
oGet1:lPassword := .F.
oGet1:lHasButton := .F.


oSBtn2 := SBUTTON():Create(oDlg)
oSBtn2:cName := "oSBtn2"
oSBtn2:cCaption := "oSBtn2"
oSBtn2:nLeft := 337
oSBtn2:nTop := 305
oSBtn2:nWidth := 52
oSBtn2:nHeight := 22
oSBtn2:lShowHint := .F.
oSBtn2:lReadOnly := .F.
oSBtn2:Align := 0
oSBtn2:lVisibleControl := .T.
oSBtn2:nType := 1     
oSBtn2:bLClicked := {|| confirma() }

oDlg:Activate()

Return

Static Function Confirma()
	  Alert(cProduto)
Return

oDlg:Activate()

Return

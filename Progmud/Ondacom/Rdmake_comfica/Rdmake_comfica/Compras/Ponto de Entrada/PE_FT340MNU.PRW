#Include 'Protheus.ch'

User Function FT340MNU()

    Local nPosUpd := ASCAN(aRotina, {|x| AllTrim(x[2]) == "Ft340UpdFil"} )
    Local nPosSav := ASCAN(aRotina, {|x| AllTrim(x[2]) == "Ft340SavAs"} )

	If nPosUpd > 0
		aRotina[nPosUpd, 2] := "U_CMFBlqBC(1)"
	EndIf

    If nPosSav > 0
		aRotina[nPosSav, 2] := "U_CMFBlqBC(2)"
	EndIf

Return aRotina

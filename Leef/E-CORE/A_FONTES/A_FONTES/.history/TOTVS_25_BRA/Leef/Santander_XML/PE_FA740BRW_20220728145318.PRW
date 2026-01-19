#INCLUDE "TOTVS.CH"

User Function FA740BRW()
	Local aSpeedLeef := {}
	Local aBotao     := {}
	if cEmpAnt == '05'  .or. cEmpAnt == '01'
	    DbSelectarea("SE1")
		if SE1->(FieldPos("E1_CBBANCO")) > 0   // Somente em empresa que tenha o COX instalado.
			aBotao   :=  { {"Boleto único(posicionado) Online Santander ", "U_SntOnlx(.T.)", 0, 4},;
						 {"Boleto Online Santander(em Lote) ", "U_LFmarkT()", 0, 4}}
			aadd( aSpeedLeef, { "Xml Online Santander", aBotao,   0 , 4 } )
		endif
	endif
Return (aSpeedLeef)

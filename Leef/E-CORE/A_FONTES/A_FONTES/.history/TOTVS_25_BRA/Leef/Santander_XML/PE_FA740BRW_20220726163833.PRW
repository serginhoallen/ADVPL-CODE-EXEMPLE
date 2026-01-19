#INCLUDE "TOTVS.CH"

User Function FA740BRW()
	Local aSpeedLeef := {}
	Local aBotao     := {}
	if cEmpAnt == '05'  .or. cEmpAnt == '01'
	//aBotao   :=  { {"Gerar Boleto Online Santander ", "U_LFmarkT()", 0, 4}}
	aBotao   :=  { {"Boleto único(posicionado) Online Santander ", "U_SntOnlx(.T.)", 0, 4}, {"Boleto Online Santander(em Lote) ", "U_LFmarkT()", 0, 4}}
	aadd( aSpeedLeef, { "Xml Online Santander", aBotao,   0 , 4 } )
	endif
Return (aSpeedLeef)

#INCLUDE "TOTVS.CH"

User Function FA740BRW()
	Local aSpeedLeef := {}
	Local aBotao     := {}
	if (cEmpAnt == '05'  .or. cEmpAnt == '01')  .and. alltrim(cFilAnt) == '0101'
		aadd(aBotao, {"Boleto Online Santander(em Lote) ", "U_LFmarkT()", 0, 4})
		aadd(aBotao, {"Boleto único(posicionado) Online Santander ", "U_SntOnlx(.T.)", 0, 4})
		aadd(aBotao, {"Imprimir Boleto (Santader Cob.On.Xml) ", "U_PrntB33()",   0 , 4, 0, NIL } )
		aadd(aBotao, {"Imprimir em Lote Boleto(Santader Cob.On.Xml) ", "U_LFBOLT()",   0 , 4, 0, NIL } )
		//aadd(aBotao, {"Consulta Boleto Santander", "U_SntXML(.T.,.F.,.T.)",   0 , 4, 0, NIL } )
		aadd(aBotao, {"Enviar único(posicionado)- NFS-e(XML+PDF)+Boleto(Santader Cob.On.Xml) ", "U_LFPDFXML(SE1->E1_NUM,SE1->E1_PREFIXO)",   0 , 4, 0, NIL } )
		aadd( aSpeedLeef, { "Xml Online Santander", aBotao,   0 , 4 } )
	endif
Return (aSpeedLeef)

#INCLUDE "TOTVS.CH"

/*/{Protheus.doc} SntdMnu
Cria menu no outras açãos da Cobrança online do Santrander (XML) para ser adicionado a chamada no PE_FA740BRW do Contas a Receber. 
@type function
@version 1.3
@author Daniel Assis
@since 8/31/2024
@param aMenu, array, recebe a array do PE FA740BRW com os menus já existentes  
@return variant, retorna a Array com o menu adiconado para o P.E.  FA740BRW
/*/
user Function SntdMnu(aMenu)
	Local aSpeedLeef := {}
	Local aBotao     := {}
	default aMenu := {}
	aSpeedLeef := aMenu
	if (cEmpAnt == '05'  .or. cEmpAnt == '01')
		if alltrim(cFilAnt) == '0101'
			aadd(aBotao, {"Boleto Online Santander(em Lote) ", "U_LFmarkT()", 0, 4})
			aadd(aBotao, {"Boleto único(posicionado) Online Santander ", "U_SntOnlx(.T.)", 0, 4})
			aadd(aBotao, {"Imprimir Boleto (Santader Cob.On.Xml) ", "U_PrntB33()",   0 , 4, 0, NIL } )
			aadd(aBotao, {"Imprimir em Lote Boleto(Santader Cob.On.Xml) ", "U_LFBOLT()",   0 , 4, 0, NIL } )
			//aadd(aBotao, {"Consulta Boleto Santander", "U_SntXML(.T.,.F.,.T.)",   0 , 4, 0, NIL } )
			aadd(aBotao, {"Enviar único(posicionado)- NFS-e(XML+PDF)+Boleto(Santader Cob.On.Xml) ", "U_LFPDFXML(SE1->E1_NUM,SE1->E1_PREFIXO)",   0 , 4, 0, NIL } )
			if u_leefer()
				aadd(aBotao, {"Configurações Cert. Digital Santander (Only Leefers)", "U_LFCerts",   0 , 4, 0, NIL } )
			endif
			aadd( aSpeedLeef, { "Xml Online Santander", aBotao,   0 , 4 } )
		else
		endif
	endif
Return (aSpeedLeef)

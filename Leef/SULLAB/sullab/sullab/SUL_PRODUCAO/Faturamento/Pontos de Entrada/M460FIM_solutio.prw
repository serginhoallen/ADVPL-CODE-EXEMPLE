#include 'protheus.ch'

/*/{Protheus.doc} M460Fim
//Ponto de entrada na geracao da nota fiscal de saida 
@author celso.junior
@since 07/06/2019
@version 1.0
@type function
/*/
User Function M460Fim()

	Local _aArea	:= GetArea()
	Local aAreaSC6	:= SC6->(GetArea())
	Local aAreaSD2	:= SD2->(GetArea())
	Local _nPosSD2  := SD2->(Recno())
	
	// #28587 Limpa campos de lote quando faturamento parcial. Mauro - Solutio. 20/11/2020.
	DbSelectArea("SD2")
	DbSetOrder(3)	// D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
	If dbSeek( xFilial("SD2") + SF2->F2_DOC + SF2->F2_SERIE + SF2->F2_CLIENTE + SF2->F2_LOJA)

		Do While !SD2->(Eof()) .And. SD2->D2_DOC + SD2->D2_SERIE + SD2->D2_CLIENTE + SD2->D2_LOJA = SF2->F2_DOC + SF2->F2_SERIE + SF2->F2_CLIENTE + SF2->F2_LOJA
		
			DbSelectArea("SC6")
			DbSetOrder(1) // C6_FILIAL, C6_NUM, C6_ITEM, C6_PRODUTO, R_E_C_N_O_, D_E_L_E_T_
			If DbSeek(xFilial("SC6") + SD2->D2_PEDIDO + SD2->D2_ITEMPV + SD2->D2_COD)
				If SC6->C6_QTDENT > 0
					RecLock("SC6",.F.)
					SC6->C6_LOTECTL := ""
					SC6->C6_LOCALIZ := ""
					MsUnlock()
				EndIf
			Endif
			
			DbSelectArea("SD2")
			DbSkip()
		
		EndDo
	
	EndIf

	//////transmissao documento e impressao
	If (cEmpAnt == "01" .and. SF2->F2_SERIE <> "NFS" .and. SF2->F2_SERIE <> "LC "  ) 
/*
		_nMens:= AVISO("Transmissão Doc e Impres. Danfe", "Selecione a opção abaixo para o documento de saída: " + Alltrim(SF2->F2_DOC) + "? " ;
		+ chr(10) + chr(10) + "Transmitir - Gerar Danfe + Boleto - tela | Transmitir - Gerar Danfe + Boleto - cliente | Cancelar " ;
		, {"Cancelar","Trans. Danfe + Bol","Enviar Danfe + Bol"}, 3)  

		Do Case

			Case (_nMens == 2)*/
			//transmissao automatica
			MsAguarde({|| AutoNfeEnv(cEmpAnt,SF2->F2_FILIAL,"0","1",SF2->F2_SERIE,SF2->F2_DOC,SF2->F2_DOC)},"Transmitindo NFe-Sefaz","Aguarde transmitindo...")
			Sleep( 6400 )//( 3200 ) //3 segundos espera - transmissão do documento
		//	u_xAutoDanfe( SF2->F2_DOC, SF2->F2_SERIEadmin , "N" )
/*
			Case (_nMens == 3)	
			MsAguarde({|| AutoNfeEnv(cEmpAnt,SF2->F2_FILIAL,"0","1",SF2->F2_SERIE,SF2->F2_DOC,SF2->F2_DOC)},"Transmitindo NFe-Sefaz","Aguarde transmitindo...")
			Sleep( 6400 )//( 3200 ) //3 segundos espera - transmissão do documento
		//	u_xAutoDanfe( SF2->F2_DOC, SF2->F2_SERIE , "S" )

		EndCase*/

	EndIf

	RestArea(aAreaSC6)
	RestArea(aAreaSD2)
	RestArea(_aArea)
	dbGoto(_nPosSD2)

Return()

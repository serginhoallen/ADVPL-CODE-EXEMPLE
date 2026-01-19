#Include 'Protheus.ch'
#include "apvt100.ch"

Static __aEtqLida := {}

User Function ACD166FI()
Local aArea		:= GetArea()
Local aTela
Local cPedido	:= CB7->CB7_PEDIDO
Local nVolume	:= 0
Local nPesoBrt	:= 0

If CB7->CB7_STATUS == "9"
	
	aTela		:= Vtsave()
	While .t.
		cEtiqueta := Space(20)
		
		VtClear
		DLVTCabec("_Numero de Volumes_",.F.,.F.,.T.)
		@ 01,00 VTSay PadR('Pedido', VTMaxCol()) //'Pegue o Produto'
		@ 02,00 VTSay cPedido
		@ 03,00 VTSay SubStr('Informe os Volumes',1, VTMaxCol())
		@ 04,00 VTGet nVolume 	Pict "@e 9999" Valid VldVol(cPedido, nVolume)
		@ 05,00 VTSay SubStr('Informe o Peso Bruto',1, VTMaxCol())
		@ 06,00 VTGet nPesoBrt 	Pict "@e 99999999" Valid VldPes(cPedido, nVolume, nPesoBrt)
		VtRead
		If nVolume > 0 .and. nPesoBrt > 0
			Exit
		Endif
	Enddo
	VTRestore(,,,,aTela)

Endif

RestArea(aArea)
Return

Static Function VldVol(cPedido, nVol)
	Local lRet		:= .T.

	IF nVol <= 0
		VTBeep(2)
		VTAlert("Numero de Volumes deve ser informado.","Aviso",.T.)
		lRet := .F.
	endif
	
Return lRet


Static Function VldPes(cPedido, nVol, nPeso)
	Local lRet		:= .T.
	Local cCodVol	:= ""
	Local lAchouB8	:= .F.
	Local nAviso	:= 0

	
	IF nVol > 99
		nAviso := DLVTAviso("DLGV001G",'Confirma a Quantidade de '+cValtoChar(nVol)+' Volumes ?', {"Sim","Nao"})
		IF nAviso == 2
			VTBeep(2)
			lRet := .F.
		Endif
	Endif

	IF lRet
		IF nPeso <= 0
			VTBeep(2)
			VTAlert("Peso deve ser informado.","Aviso",.T.)
			lRet := .F.
		endif
	endif

	IF lRet

		DbSelectArea("SC9")
		SC9->(DbSetOrder(1))
		SC9->(MsSeek(xFilial("SC9") + cPedido ))
		While !SC9->(Eof()) .and. SC9->(C9_FILIAL + C9_PEDIDO) == xFilial("SC9") + cPedido
			
			RecLock("SC9",.F.)
			SC9->C9_MQTDVOL := nVol
			SC9->C9_MPESBRT := nPeso
			MsUnLock()
		
			SC9->(DbSkip())
		End
		
		//***********************************************************
		// Gero registro na tabela padrão CB6 - Volumes de Embalagem
		//***********************************************************
		cCodVol := GetSX8Num("CB6","CB6_VOLUME")
		ConfirmSX8()
		
		DbSelectArea("CB6")
		RecLock("CB6",.T.)
		CB6->CB6_FILIAL := xFilial("CB6")
		CB6->CB6_VOLUME := cCodVol
		CB6->CB6_PEDIDO := cPedido
		CB6->CB6_TIPVOL := "001"
		CB6->CB6_STATUS := "1" // ABERTO
		MsUnlock()
		
		// Gera etiqueta de VOLUME
		CBGrvEti('05',{cCodVol,cPedido,"",""})
		
		//***********************************************************
		// Gera registro na tabela de Produtos Separados - CB9
		//***********************************************************
		For __x := 1 to Len(__aEtqLida)
			CB0->(DbSetOrder(1))
			CB0->(MsSeek(xFilial("CB0") + __aEtqLida[__x]))
			
			CB8->(DbSetOrder(1))
			CB8->(MsSeek(xFilial("CB8") + CB7->CB7_ORDSEP))
			While !CB8->(Eof()) .and. CB8->(CB8_FILIAL+CB8_ORDSEP) == xFilial("CB8") + CB7->CB7_ORDSEP
				
				lAchouB8	:= .F.
				IF CB8->CB8_PROD == CB0->CB0_CODPRO
					Exit
					lAchouB8	:= .T.
				endif
			
				CB8->(DbSkip())
			End
			
			IF lAchouB8
				RecLock("CB9",.T.) 
				CB9->CB9_FILIAL := xFilial("CB9")
				CB9->CB9_ORDSEP := CB7->CB7_ORDSEP
				CB9->CB9_CODETI := __aEtqLida[__x]
				CB9->CB9_PROD   := CB0->CB0_CODPRO
				CB9->CB9_CODSEP := CB7->CB7_CODOPE
				CB9->CB9_ITESEP := CB8->CB8_ITEM
				CB9->CB9_SEQUEN := CB8->CB8_SEQUEN
				CB9->CB9_LOCAL  := CB0->CB0_LOCAL
				CB9->CB9_LCALIZ := CB0->CB0_LOCALI
				CB9->CB9_NUMSER := CB0->CB0_NUMSER
				CB9->CB9_LOTSUG := CB0->CB0_LOTE
				CB9->CB9_PEDIDO := cPedidoV
				CB9->CB9_VOLUME := cCodVol
				CB9->CB9_QTESEP := CB0->CB0_QTDE
				CB9->CB9_STATUS := "1"
				MsUnlock()
			Endif
			
		next
	endif

Return lRet



User Function V166VLD()
Local aArea	:= GetArea()
Local lRet 	:= .T.
Local cEtiq	:= Paramixb[01]
Local nQtde	:= Paramixb[02]

DbSelectArea("CB0")
DbSetOrder(1)
IF MsSeek(xFilial("CB0") + cEtiq)
	
	aADD(__aEtqLida,cEtiq)
	
	RecLock("CB0",.F.)
	CB0->CB0_LOCALIZ := "SAIDA"
	MsUnLock()
Endif

RestArea(aArea)
Return lRet


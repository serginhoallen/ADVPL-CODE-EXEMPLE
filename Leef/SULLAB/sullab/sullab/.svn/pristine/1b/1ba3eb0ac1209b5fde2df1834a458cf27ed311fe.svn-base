#INCLUDE "TOTVS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A240AltPv ºAutor  ³Cristiano Oliveira   º Data ³ 08/03/2020 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Altera Pedidos de Venda, inclusive campos bloqueados de     º±±
±±º          ³integração do módulo Gestão de Contratos - SIGAGCT          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SULLAB                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function A240AltPv( cAlias, nReg, nOpcx )

	Local nLinha		:= 010
	Local lGrava		:= .F.
	Local lEdita		:= .T. // ESPERA PARA MV_ CONTROLE DE ALTERAÇÃO POR USUÁRIO NO FUTURO

	Local oFECENT      
	Local oVEND1       
	Local oOBSNFSE      
	Local oOBSINT       

	Private cFECENT		:= (cAlias)->C5_FECENT
	Private cVEND1	    := (cAlias)->C5_VEND1     
	Private mOBSNFSE	:= (cAlias)->C5_OBSNFSE
	Private mOBSINT		:= (cAlias)->C5_OBSINT    

	Define MsDialog oDlg01 Title "ALTERA PEDIDO" From 000,000 To 350, 650 Pixel

	@ nLinha, 010 Say OemToAnsi("Data da Enrega") Of oDlg01 Pixel
	@ nLinha, 060 MsGet oFECENT Var cFECENT of oDlg01  Pixel When lEdita
	nLinha += 015

	@ nLinha, 010 Say OemToAnsi("Vendedor") Of oDlg01 Pixel
	@ nLinha, 060 MsGet oVEND1 Var cVEND1 of oDlg01  Pixel F3 "SA3" When lEdita
	nLinha += 015

	@ nLinha, 010 SAY "Observação NFS-e" Of oDlg01 Pixel
	@ nLinha, 060 Get oOBSNFSE Var mOBSNFSE MEMO Size 200, 050 Of oDlg01 Pixel When lEdita
	nLinha += 055

	@ nLinha, 010 SAY "Observação Interno" Of oDlg01 Pixel
	@ nLinha, 060 Get oOBSINT Var mOBSINT MEMO Size 200, 050 Of oDlg01 Pixel When lEdita
	nLinha += 055   

	@ nLinha, 120 Button 'Gravar'	Size 030,015 Of oDlg01 Pixel Action ( oDlg01:End(), lgrava:= .T. )
	@ nLinha, 160 Button 'Cancelar'	Size 030,015 Of oDlg01 Pixel Action ( oDlg01:End(), lgrava:= .F. )

	Activate MsDialog oDlg01 Centered

	If	lGrava .AND. lEdita 
		DbSelectArea(cAlias)
		RecLock(cAlias, .F. )		
		(cAlias)->C5_FECENT  := cFECENT		   
		(cAlias)->C5_VEND1   :=	cVEND1	
		(cAlias)->C5_OBSNFSE := mOBSNFSE
		(cAlias)->C5_OBSINT  :=	mOBSINT	
		MsUnlock()

		//atualizando os intes do pedido dee venda campo entrega
		dbSelectArea("SC6")
		dbSetOrder(1)
		dbSeek(xFilial("SC6") + (cAlias)->C5_NUM)
		if (Found())
			Do While !SC6->(EOF()) .and. SC6->C6_NUM == (cAlias)->C5_NUM
				if (SC6->C6_QTDVEN > SC6->C6_QTDENT)
					RecLock("SC6", .F. )
					SC6->C6_ENTREG := cFECENT
					SC6->(MsUnlock())
				endif
				SC6->(dbSkip())
			EndDo
		endif
		
		// #27433 Solicitado qua a data de entrega da liberação, também seja alterada. Mauro - Solutio. 26/06/2020.
		DbSelectArea("SC9")
		DbSetOrder(1)
		DbSeek(xFilial("SC9") + (cAlias)->C5_NUM)
		If (Found())
			Do While !SC9->(EOF()) .and. SC9->C9_PEDIDO == (cAlias)->C5_NUM
					RecLock("SC9", .F. )
					SC9->C9_DATENT := cFECENT
					SC9->(MsUnlock())
					SC9->(dbSkip())
			EndDo
		EndIf
		
	EndIf


	//(cAlias)->C6_ENTREG  := // VERIFICAR A NECESSIDADE DE FAZER UM LAÇO NA SC6 GRAVANDO ESSA DATA DE ENTREGA EM TODOS OS ITENS

Return()

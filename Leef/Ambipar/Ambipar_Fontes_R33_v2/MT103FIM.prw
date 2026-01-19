#Include 'Protheus.ch' 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MT103FIM  ºAutor  ³ Experfite          º Data ³  18/02/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Tratamento para gravacao complementar da nota fiscal de    º±±
±±º          ³ entrada                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MT103FIM()

Local nOpcx := ParamIXB[1]
Local nOpcA := ParamIXB[2]
Local aAreaSE1 := SE1->(GetArea()) //Chamado 20190815387605. 

If nOpcx == 3
   If nOpcA == 1 
   		If SF1->(FieldPos('F1_MENNOT2')) > 0 .And. ValType(VAR_IXB) == 'C'
	   		RecLock('SF1',.F.)
	   		SF1->F1_MENNOT2 := VAR_IXB
	   		MsUnLock()
		EndIf

		//Chamado 20190815387605. Inclusão do nr do chamado wf no título a receber NCC gerado por nota de entrada 
		//Wanderson Torrezan - 20/08/2019
		
			If AllTrim(SF1->F1_TIPO) == "D"
				SE1->(DbSetOrder(2))
				if SE1->(DbSeek(xFilial("SE1")+SF1->F1_FORNECE+SF1->F1_LOJA+SF1->F1_SERIE+SF1->F1_DOC))
					While (!Eof()) .And. (xFilial("SE1")+SF1->F1_FORNECE+SF1->F1_LOJA+SF1->F1_SERIE+SF1->F1_DOC ==	SE1->E1_FILIAL+SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_PREFIXO+SE1->E1_NUM)
				   		RecLock('SE1',.F.)
				   			SE1->E1_ZZCHAMA := SF1->F1_ZZCHAMA
						MsUnLock()
						dbSkip()
					EndDo
				EndIf
				RestArea(aAreaSE1)
			endif
		//*********************************************************************************************************

	ElseIf ValType(VAR_IXB) == 'C'
		VAR_IXB := ''
	EndIf
EndIf			 		   		

Return NIL

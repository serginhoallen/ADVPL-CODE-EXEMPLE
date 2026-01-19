
/*/{Protheus.doc} GeraNota
Gera o Documento de Saída e retorna o seu número correspondente
@type function
@author Elton Teodoro Alves
@since 27/11/2017
@version 12.1.17
@param cNumPed, Caracter, Número do Pedido de Venda
@param cSerie, Caracter, Série do Documento de Saída
@return Caracter, Número do Documento de Saída Gerado
/*/
User Function GeraNota( cNumPed, cSerie )
	
	Local aPvs     := {}
	Local cNota    := ""
	
	DbSelectArea("SC9")
	SC9->(DbGoTop())
	SC9->(DbSetOrder(1))
	
	If SC9->(DbSeek(xFilial("SC9") + cNumPed))
		Do While SC9->(!EOF() .And. SC9->(C9_FILIAL + C9_PEDIDO) == xFilial("SC9") + cNumPed)
			Reclock("SC9",.F.)
			Replace C9_BLEST With ""
			Replace C9_BLCRED With ""
			MsUnlock()
			DbSelectArea("SC5")
			SC5->(DbSetOrder(1))
			If SC5->(DbSeek(xFilial("SC5") + SC9->C9_PEDIDO))
				DbSelectArea("SC6")
				SC6->(DbSetOrder(1))
				If SC6->(DbSeek(xFilial("SC9") + SC9->C9_PEDIDO + SC9->C9_ITEM + SC9->C9_PRODUTO))
					DbSelectArea("SE4")
					SE4->(DbSetOrder(1))
					If SE4->(DbSeek(xFilial("SE4") + SC5->C5_CONDPAG))
						DbSelectArea("SB1")
						SB1->(DbSetOrder(1))
						If SB1->(DbSeek(xFilial("SB1") + SC9->C9_PRODUTO))
							DbSelectArea("SB2")
							SB2->(DbSetOrder(1))
							If	SB2->(DbSeek(xFilial("SB2") + SC9->C9_PRODUTO + SC9->C9_LOCAL))
								DbSelectArea("SF4")
								SF4->(DbSetOrder(1))
								If	SF4->(DbSeek(xFilial("SF4") + SC6->C6_TES))
									Aadd(aPvs,{;
										SC9->C9_PEDIDO,;
										SC9->C9_ITEM,;
										SC9->C9_SEQUEN,;
										SC9->C9_QTDLIB,;
										SC9->C9_PRCVEN,;
										SC9->C9_PRODUTO,;
										.F.,;
										SC9->(RecNo()),;
										SC5->(RecNo()),;
										SC6->(RecNo()),;
										SE4->(RecNo()),;
										SB1->(RecNo()),;
										SB2->(RecNo()),;
										SF4->(RecNo())})
								EndIf
							EndIf
						EndIf
					EndIf
				EndIf
			EndIf
			SC9->(Dbskip())
		EndDo
		
		//cNota := MaPvlNfs(aPvs,cSerie, .F., .F., .F., .F., .F., 0, 0, .F., .F.)
	    cNota := MaPvlNfs(aPvs,PADR(cSerie,TamSX3("F2_SERIE")[1] ), .F., .F., .F., .F., .F., 0, 0, .F., .F.)
		
	EndIf
			
Return(cNota)
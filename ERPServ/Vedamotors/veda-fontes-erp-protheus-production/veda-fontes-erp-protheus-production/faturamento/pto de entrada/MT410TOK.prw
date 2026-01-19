#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MT410TOK  ºAutor  ³Fabricio Cargnin    º Data ³  10/24/18   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ PE na validacao total do pedido de vendas                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MT410TOK()
************************
	Local lRet     :=.T.
	Local dDateMax
	Local nDiasMeta:=SuperGetMV("VD_ENTMETA",.F.,1)
	Local dDataMeta
	Local nTotQtd := 0
	Local nLimite:=SuperGetMV("VD_LIMITPV",.F.,2)
	
	If ( FunName()=="MATA410" .or. FunName()=="MATA440" ) .AND. M->C5_TIPO=="N"

		If len(aCols)>nLimite
			Aviso("Limite de ITENS (MT410TOK)","Limite de itens do pedido é de no máximo "+Transf(nLimite,"@E 9,999")+" itens por pedido.",{"Volta"})    
			lRet:=.F.
		Endif

		If lRet 
			If PARAMIXB[1]==3 .or. PARAMIXB[1]==4  /// Inclusão ou alteração
		
				nTotQtd :=U_VD410PCM()
				dDateMax:=u_fVDCalcP(M->C5_NUM,.F.,.T.,M->C5_CLIENTE,M->C5_LOJACLI,,nTotQtd)
				
				If dDateMax>M->C5_ENTREG
				lRet:=u_fVDPenEnt(dDateMax, M->C5_NUM,.T.)
				Else
					dDataMeta:=dDateMax+U_fVDDiaUS(MAX(dDateMax,M->C5_ENTREG), nDiasMeta)
					M->C5_ENTMAX:=dDateMax
					M->C5_ENTMETA:=If(DDATABASE>dDataMeta,DDATABASE,dDataMeta)
					M->C5_ENTLIB:=" "
				Endif
				
				lRet:=fValItens(M->C5_ENTREG)

				If(M->C5_ENTREG<>SC5->C5_ENTREG)
					
					If(M->C5_ENTREG<>SC5->C5_ENTREG .AND. (!EMPTY(M->C5_ENTREG)))
						If(M->C5_ENTREG<Date())
							Aviso("Data de entrega","A data de entrega do pedido deve ser igual a data atual("+dtoc(Date())+") ou maior. Por favor, verifique.",{"Ok"})
							lRet:=.F.
						EndIf
					EndIf
				
				EndIf

			Endif
		Endif

	Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MT410TOK  ºAutor  ³Willian Wamser		   º Data ³  22/02/22 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validação dos itens do pedido			                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fValItens(dDtEntrega)

	Local i:=1
	Local lRetorno:=.T.
	Local nPosDtEnt:=gdFieldPos("C6_ENTREG " , aHeader)
	Local nPosRecno:=gdFieldPos("C6_REC_WT" , aHeader)

	While(i<=Len(aCols))
	
		If(INCLUI)
			If(aCols[i][nPosDtEnt]<>dDtEntrega)
				lRetorno:=.F.
				Aviso("Data de entrega","A data de entrega do item "+cValtoChar(i)+" deve ser igual a data de entrega do pedido.",{"Ok"})
			EndIf
		ElseIf(ALTERA)
			If(aCols[i][nPosDtEnt]<>dDtEntrega .and. fItemNota(aCols[i][nPosRecno]))
				lRetorno:=.F.
				Aviso("Data de entrega","A data de entrega do item "+cValtoChar(i)+" deve ser igual a data de entrega do pedido.",{"Ok"})
			EndIf
		EndIf

		i+=1
	EndDo

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MT410TOK  ºAutor  ³Willian Wamser		   º Data ³  22/02/22 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se o item passado por recno tem a nota preenchida.º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static function fItemNota(nRecno)

	Local lRetorno:=.F.

	DbSelectArea("SC6")
	DbSetOrder(1)
	DbGoTo(nRecno)

	lRetorno:= (SC6->C6_NOTA =='' .or. Empty(SC6->C6_NOTA))

Return lRetorno

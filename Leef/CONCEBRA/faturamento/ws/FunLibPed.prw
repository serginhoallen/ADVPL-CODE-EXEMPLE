#include "totvs.ch"
#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FunLibPedº Autor ³ Diego Bueno	 º Data ³  21/02/17   	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao//³ExpN1: Registro do SC6                                     º±±
//            ³ExpN2: Quantidade a Liberar                                º±±
//            ³ExpL3: Bloqueio de Credito f                               º±±
//            ³ExpL4: Bloqueio de Estoque                                 º±±
//            ³ExpL5: Avaliacao de Credito                                º±±
//            ³ExpL6: Avaliacao de Estoque                                º±±
//            ³ExpL7: Permite Liberacao Parcial                           º±±
//            ³ExpL8: Tranfere Locais automaticamente                     º±±
//            ³ExpA9: Empenhos ( Caso seja informado nao efetua a gravacaoº±±
//            ³       apenas avalia ).                                    º±±
//            ³ExpbA: CodeBlock a ser avaliado na gravacao do SC9         º±±
//            ³ExpAB: Array com Empenhos previamente escolhidos           º±±
//            ³       (impede selecao dos empenhos pelas rotinas)         º±±
//            ³ExpLC: Indica se apenas esta trocando lotes do SC9         º±±
//            ³ExpND: Valor a ser adicionado ao limite de credito         º±±
//            ³ExpNE: Quantidade a Liberar - segunda UM         		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Concebra			                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function FunLibPed(_cFilial,_cNumPed)
	Local aArea    	:= GetArea()
	Local aAreaSC6  := SC6->(GetArea())
	Local aAreaSC9	:= SC9->(GetArea())
	Local aAreaSC5	:= SC5->(GetArea())
	Local aAreaSB2	:= SB2->(GetArea())
	Local aAreaSUA := SUA->(GetArea())
	Local aRegSC6  	:= {}
	Local aPvlNfs  	:= {}
	Local lCredito 	:= .t.
	Local lEstoque 	:= .t.
	Local lLiber   	:= .t.
	Local lTransf  	:= .f.
	Local lRet		:= .F.
	Default _cNumPed:= ""
	Default _cFilial:= ""

	SC5->(DbSelectArea("SC5"))
	SC5->(DbSetOrder(1))
	SC5->(DbGotop())
	if ! Empty(_cNumPed) .And. ! Empty(_cFilial) .And. SC5->(DbSeek(_cFilial + _cNumPed))
		//
		SC6->(DbSelectArea("SC6"))
		SC6->(DbSetOrder(1))
		SC6->(DbGotop())
		If SC6->(DbSeek( SC5->( C5_FILIAL + C5_NUM )))

			lCredito := .F.
			lEstoque := .F.
			lLiber   := .F.
			lTransf  := .F.

			If alltrim(GetMv("MV_ESTNEG")) == "S"
				lAvEst := .f.
			Else
				lAvEst := .t.
			Endif

			BEGIN TRANSACTION

				While ! SC6->(Eof()) .and. SC6->C6_FILIAL == _cFilial .and. SC6->C6_NUM == _cNumPed

					// Verifica se nao esta liberado
					SC9->(DbSelectArea("SC9"))
					SC9->(DbSetOrder(1)) //C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO+C9_BLEST+C9_BLCRED                                                                                             
					If SC9->(DbSeek( SC6->(C6_FILIAL + C6_NUM + C6_ITEM ) ))						
						SC6->(DbSkip())  
						loop					
					EndIf

					nQtdLib := SC6->C6_QTDVEN - SC6->C6_QTDENT // Diego - 13/12/17 - subtrair a quantidade ja entregue, para liberar apenas o saldo restante
					MaLibDoFat(SC6->(RecNo()),@nQtdLib,@lCredito,@lEstoque,.T.,lAvEst,lLiber,lTransf)//Não esta liberando. por que esta dando bloqueio de estoque
					SC6->(MaLiberOk({SC5->C5_NUM},.F.))
					lRet := .T.
					SC6->(DbSkip())  

				Enddo

				SC5->(RecLock("SC5",.F.))
				SC5->C5_LIBEROK = "S"
				SC5->(MsUnlock())
				
			END TRANSACTION
		else		
			MsgStop("Falha ao Liberar Pedido de Vendas " + _cNumPed + " Filial " + _cFilial, "FunLibPed (SC6)" )
			lRet := .F.
		Endif

	else
		MsgStop("Falha ao Liberar Pedido de Vendas " + _cNumPed + " Filial " + _cFilial, "FunLibPed (SC5)" )
		lRet := .F.
	endif

	RestArea(aAreaSB2)
	RestArea(aAreaSC6)
	RestArea(aAreaSC9)
	RestArea(aAreaSC5)
	RestArea(aAreaSUA)
	RestArea(aArea)
Return(lRet)
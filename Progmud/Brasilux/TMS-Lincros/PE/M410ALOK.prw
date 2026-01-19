//Bibliotecas
#Include "TOTVS.ch"

User Function M410ALOK()

	Local lRet := .T.
	Local cC5ENVTMS := SC5->C5_ENVTMS
	Local cC5RETTMS := SC5->C5_RETTMS
	Local cC5ERRTMS := SC5->C5_ERRTMS
	Local cC5LIBROK := SC5->C5_LIBEROK
	Local cC5NOTA   := SC5->C5_NOTA

	If ALTERA   //Alteração

		if ALLTRIM(cC5LIBROK) == 'S' .AND. Empty(cC5NOTA) .AND. ALLTRIM(cC5ENVTMS) == 'S' .AND. alltrim(cC5RETTMS) == 'N' .AND. Alltrim(cC5ERRTMS) == 'N'  .OR. Alltrim(cC5ERRTMS) == 'S'
			FWAlertWarning("Pedido enviado ao TMS, portanto não pode ser alterado", "Atenção")
			return .F.
		endif

		if ALLTRIM(cC5LIBROK) == 'S' .AND. Empty(cC5NOTA) .AND. ALLTRIM(cC5ENVTMS) == 'S' .AND. alltrim(cC5RETTMS) == 'S' .AND. Alltrim(cC5ERRTMS) == 'N'  .OR. Alltrim(cC5ERRTMS) == 'S'
			FWAlertWarning("Pedido ja foi enviado ao TMS, portanto não pode ser alterado", "Atenção")
			return .F.
		endif

	ElseIf !INCLUI .And. !ALTERA    //Exclusão

		if ALLTRIM(cC5LIBROK) == 'S' .AND. Empty(cC5NOTA) .AND. ALLTRIM(cC5ENVTMS) == 'S' .AND. alltrim(cC5RETTMS) == 'N' .AND. Alltrim(cC5ERRTMS) == 'N'  .OR. Alltrim(cC5ERRTMS) == 'S'
			FWAlertWarning("Pedido enviado ao TMS, não pode ser excluido", "Atenção")
			return .F.
		endif

		if ALLTRIM(cC5LIBROK) == 'S' .AND. Empty(cC5NOTA) .AND. ALLTRIM(cC5ENVTMS) == 'S' .AND. alltrim(cC5RETTMS) == 'S' .AND. Alltrim(cC5ERRTMS) == 'N'  .OR. Alltrim(cC5ERRTMS) == 'S'
			FWAlertWarning("Pedido ja foi enviado ao TMS, portanto não pode ser alterado", "Atenção")
			return .F.
		endif

	EndIf

Return lRet


User Function MA410LEG()
	Local aArea  := GetArea()
	Local aCores := ParamIXB

	aAdd(aCores, {'BR_PINK', 'Pedido Enviado ao TMS'})


	RestArea(aArea)
Return aCores

User Function MA410COR()
	Local aArea  := GetArea()
	Local aCores := {}

	aAdd(aCores,{"Empty(C5_LIBEROK) .And. Empty(C5_NOTA) .And. Empty(C5_BLQ)" , "ENABLE","Pedido em Aberto"})
	aAdd(aCores,{"!Empty(C5_NOTA)  .Or. C5_LIBEROK=='E' .And.  Empty(C5_BLQ)" , "DISABLE","Pedido Encerrado"})
	aAdd(aCores,{"!Empty(C5_LIBEROK) .AND. Empty(C5_NOTA) .And. Empty(C5_BLQ) .AND. ALLTRIM(C5_ENVTMS) == 'N' .AND. alltrim(C5_RETTMS) == 'N' .AND. Alltrim(C5_ERRTMS) == 'N'" , "YELLOW","Pedido liberado para envio TMS" })
	aAdd(aCores,{"C5_BLQ == '1'" , "BR_AZUL","Pedido Bloqueado por Regra"})
	aAdd(aCores,{"C5_BLQ == '2'" , "BR_LARANJA","Pedido Bloqueado por Verba"})
	aAdd(aCores, {"ALLTRIM(C5_LIBEROK) == 'S' .AND. Empty(C5_NOTA) .AND. ALLTRIM(C5_ENVTMS) == 'S'", 'BR_PINK','Pedido Enviado ao TMS'})

	RestArea(aArea)

//Return  aCores
Return  aCores

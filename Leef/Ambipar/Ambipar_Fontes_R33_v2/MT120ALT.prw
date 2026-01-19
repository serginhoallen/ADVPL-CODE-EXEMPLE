/*/{Protheus.doc} MT120ALT
@author wanderson.torrezan
@since 17/01/2019
@version P12
@return bloquear a alteração de PC parcialmente entregue. 
//      Só poderá ser possível alterar pedido não aprovado, em aprovação ou aprovado e não entregue. 
@see Chamado 20180207235493
OBS: 2021.11.01. Anderson Fernandes - Alteração data previsão #73104
/*/
User Function MT120ALT()
	Local 	lExecuta 	:= .T.
	Local   cQuery		:= ""		// Recebe a Query
	Local 	cAliasQRY 	:= ""		// Recebe o Proximo alias disponivel
	Local 	aArea 		:= GetArea()
	Local   cPedido   := SC7->C7_NUM //ca120num

	If Paramixb[1] == 4  // Alteração    
		cAliasQRY := GetNextAlias()

		cQuery += " select SC7.C7_FILIAL, SC7.C7_NUM, sum(SC7.C7_QUJE+SC7.C7_QTDACLA) as RECEBI , SC7.C7_DATPRF " 
		cQuery += " FROM SC7000 as SC7 " 
		cQuery += " WHERE SC7.D_E_L_E_T_ <> '*' " 
		cQuery += " AND SC7.C7_FILIAL = " + SC7->C7_FILIAL + " "
		cQuery += " AND SC7.C7_NUM = " + SC7->C7_NUM + " "
		cQuery += " GROUP BY C7_FILIAL, C7_NUM , C7_DATPRF "	
		cQuery := ChangeQuery(cQuery)

		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cAliasQRY, .F., .T. )
        if (cAliasQRY)->RECEBI > 0 
    	    lExecuta := .F.
            Alert("Não é possível alterar um Pedido de Compra que já possui um Documento de Entrada vinculado."+ Chr(13) + Chr(10) +" Operação Cancelada!"+ Chr(13) + Chr(10) +"[MT120ALT]")
 		EndIf

  
		(cAliasQRY)->( dbCloseArea() )		

		//altera data de entrega
		//Chamado #76389 - Logithink
		DbSelectArea('SC7')
		DbSetOrder(1)
		DbGotop()
		If DbSeek(xfilial()+cPedido)
			While !Eof() .and. cPedido==SC7->C7_NUM
				RecLock("SC7",.F.)
				If Day(dDataBase) > 20 
					SC7->C7_DATPRF := firstDay(lastday(ddatabase)+1)
				Else
					SC7->C7_DATPRF := dDataBase
				EndIf
				MsUnLock()
				DbSkip()
			End
		Endif

	EndIf

RestArea(aArea) 
Return( lExecuta ) 

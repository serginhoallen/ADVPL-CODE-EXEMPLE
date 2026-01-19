#INCLUDE "PROTHEUS.CH"
/*
Jean Rehermann - Solutio IT - 19/04/2021
MT100LOK - Ponto de entrada na validação da linha do item no browse do documento de entrada
Criado para validar o campo D1_SERVIC para não permitir uso do serviço 810 do processo de
entrada do WMS com controle de qualidade.
*/
User Function MT100LOK()

Local lRet    := .T.
Local nCFOP   := ""
Local nPosCod := aScan( aHeader, {|x| AllTrim( x[2] ) == "D1_COD"    } )
Local nPosCfo := aScan( aHeader, {|x| AllTrim( x[2] ) == "D1_CF"     } )
Local nPosSrv := aScan( aHeader, {|x| AllTrim( x[2] ) == "D1_SERVIC" } )
Local aArea   := GetArea()

nCFOP := AllTrim( aCols[ n, nPosCfo ] )
cProd := aCols[ n, nPosCod ]

If !SubStr( nCFOP, 2, 3 ) $ "124/902"
	dbSelectArea("SB1")
	dbSetOrder(1)
	dbSeek( xFilial("SB1") + cProd )
	If SB1->B1_TIPOCQ == "Q" .And. aCols[ n, nPosSrv ] <> "800"

		//Atualiza o campo D1_SERVIC para 800
		aCols[ n, nPosSrv ] := "800"
	EndIf
EndIf
//---Leef - Douglas - CH       - 27/02/2023
If alltrim(nCFOP) == "2101"
   If !MSGNOYES( "Verificar o uso do TES correto, conforme a origem do produto importado/nacional. Deseja continuar?", "Atenção" )
      lRet := .F.
   Endif
Endif
//-----------------------------------------
RestArea( aArea )

Return( lRet )

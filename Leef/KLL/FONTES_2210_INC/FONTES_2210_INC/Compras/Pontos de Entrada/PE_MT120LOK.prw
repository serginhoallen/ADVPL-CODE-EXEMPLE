#INCLUDE "TOTVS.ch"

/*/{Protheus.doc} MT120LOK
PE usado para validar cada Linha na tela de PC / AE.
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 25/11/2021
@return logical, .T. se a linha estiver válida ou .F. caso contrário
/*/
User Function MT120LOK()

    Local lOk     := .T.
    Local nPosTES := aScan(aHeader,{|x| AllTrim(x[2]) == "C7_TES"})
    Local nPosSC  := aScan(aHeader,{|x| AllTrim(x[2]) == "C7_NUMSC"})

    If( .NOT. Empty( aCols[ n, nPosTES ] ) .And. .NOT. Empty( aCols[ n, nPosSC ] ) )

        // TES atualiza o Ativo Fixo.
        If Posicione( "SF4", 1, xFilial("SF4") + aCols[ n, nPosTES ], "F4_ATUATF" ) == "S"

            // SC deverá estar Aprovada para que seja utilizada.
            If .NOT. LiberSC( aCols[ n, nPosSC ] )
                lOk := .F.
                Help( ,, "HELP","MT120LOK", "Não é possível utilizar a SC " + aCols[ n, nPosSC ] + " pois ela não está Aprovada pelos respectivos Aprovadores.", 1, 0)
            EndIf
        EndIf
    EndIf

Return( lOk )


/*/{Protheus.doc} LiberSC
Verifica se liberados os registros da SRC
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 25/11/2021
@return logical, .T. se estiver válida ou .F. caso contrário
/*/
Static Function LiberSC( cNumSC )

	Local lRet    := .T.
    Local cFilSCR := xFilial("SCR")

    cNumSC := PadR( cNumSC, Len(SCR->CR_NUM) )

	dbSelectArea("SCR")
	dbSetOrder(2) //CR_FILIAL+CR_TIPO+CR_NUM+CR_USER
	If ( dbSeek( cFilSCR + "SC" + cNumSC ) )
		While ( !SCR->(EOF()) .and. SCR->CR_FILIAL == cFilSCR .and. SCR->CR_TIPO == "SC" .and. SCR->CR_NUM == cNumSC )
			If ( SCR->CR_STATUS == "01" .or. SCR->CR_STATUS == "02" .or. SCR->CR_STATUS == "04" .or. SCR->CR_STATUS == "06" )

                // CR_STATUS:
            	// 01 - Bloqueado p/ sistema (aguardando outros niveis) 
                // 02 - Aguardando Liberacao do usuario                 
                // 03 - Pedido Liberado pelo usuario                    
                // 04 - Pedido Bloqueado pelo usuario                   
                // 05 - Pedido Liberado por outro usuario               
                // 06 - Documento Rejeitado

				lRet := .F.
				Exit
			EndIf
			SCR->(dbSkip())
		EndDo
	EndIf

Return( lRet )

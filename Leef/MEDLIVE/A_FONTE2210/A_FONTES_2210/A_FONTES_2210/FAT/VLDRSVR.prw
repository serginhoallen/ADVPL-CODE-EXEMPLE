#Include 'Protheus.ch'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"


USER FUNCTION VLDRSVR()

	Local lRet     := .F.
	Local cReserva := SC0->C0_QUANT
	Local cProd    := AllTrim(SC0->C0_PRODUTO)
	Local nC0QUANT := aScan( aHeader, {|x| AllTrim( x[2] ) == "C0_QUANT"    } )
	Local nT       := 1

	if ALTERA .AND. !Inclui                        //Se altera e não inclui
		If alltrim(aCols[nT][3]) == alltrim(cProd) //Se produto da posicionado na tabela é o mesmo da linha
			If aCols[nT][nC0QUANT] <> cReserva     //Se houve alterações
				Help(, , "Alerta", , "Não pode ser feita alteração posterior a inclusão da reserva", 1, 0, , , , , ,{"Incluir nova reserva"} )
				Return lRet
			endif
		endif
	endif

	lRet := .T.

Return lRet

#Include 'Protheus.ch'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"


USER FUNCTION M430LIOK()

	Local lRet     := .F.
	Local cReserva := SC0->C0_QUANT
	Local cProd    := AllTrim(SC0->C0_PRODUTO)
	Local nC0QUANT := aScan( aHeader, {|x| AllTrim( x[2] ) == "C0_QUANT"    } )
	Local nT       := 1

	if ALTERA .AND. !Inclui
		For nT := 1 To len(aCols)
			If alltrim(aCols[nT][3]) == alltrim(cProd)
				If aCols[nT][nC0QUANT] <> cReserva
					Help(, , "Alerta", , "Não pode ser feita alteração posterior a inclusão da reserva", 0, 0, , , , , ,{"Incluir nova reserva"} )
				endif
			endif
		Next
	endif

	lRet := .T.

Return lRet

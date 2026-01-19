#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MT410CPY
Ponto de Entrada para fazer limpeza dos campos que obrigatoriamente precisam ser repreenchidos
pelo operador

@type function
@author Rafael Scheibler
@since 11/08/2021
@version P12.1.25

@return lRet
/*/

User Function MT410CPY()

Local aAreaSC5 := {}

Local nPosTES    := GDFIELDPOS("C6_TES")
Local nPosCF     := GDFIELDPOS("C6_CF")

Local nPosPedCli := GDFIELDPOS("C6_PEDCLI")
Local nPosItemCl := GDFIELDPOS("C6_ITEMCLI")

Local nPosItemPC := GDFIELDPOS("C6_ITEMPC")
Local nPosNumPC  := GDFIELDPOS("C6_NUMPCOM")

Local nx

Begin Sequence

    aAreaSC5 := SC5->(GetArea())

    M->C5_ESPECI1 := Space(TamSx3("C5_ESPECI1")[1])
    M->C5_VOLUME1 := 0

    M->C5_ESPECI2 := Space(TamSx3("C5_ESPECI2")[1])
    M->C5_VOLUME2 := 0

    M->C5_ESPECI3 := Space(TamSx3("C5_ESPECI3")[1])
    M->C5_VOLUME3 := 0

    M->C5_ESPECI4 := Space(TamSx3("C5_ESPECI4")[1])
    M->C5_VOLUME4 := 0

    M->C5_PESOL := 0
    M->C5_PBRUTO := 0

    M->C5_MENSEXO := Space( TamSX3("C5_MENSEXO")[ 1 ] )
    M->C5_MENNOTA := Space( TamSX3("C5_MENNOTA")[ 1 ] )

    M->C5_INDPRES := "0"
    M->C5_CONDPAG := Space( TamSX3("C5_CONDPAG")[ 1 ] )

    RestArea(aAreaSC5)

    //Atualiza Grid
    For nx := 1 To Len(aCols)		
        
        aCols[nx][nPosTES]    := Space( TamSX3("C6_TES")[ 1 ] )	
        aCols[nx][nPosCF]     := Space( TamSX3("C6_CF")[ 1 ] )	
        aCols[nx][nPosPedCli] := Space( TamSX3("C6_PEDCLI")[ 1 ] )	
        aCols[nx][nPosItemCl] := Space( TamSX3("C6_ITEMCLI")[ 1 ] )	
        aCols[nx][nPosItemPC] := Space( TamSX3("C6_ITEMPC")[ 1 ] )	
        aCols[nx][nPosNumPC]  := Space( TamSX3("C6_NUMPCOM")[ 1 ] )	

    Next nx

End Sequence

Return()

#include 'protheus.ch'

/*/{Protheus.doc} MT103NFE
PE chamado na rotina de Documento de Entrada.
Tarefa #23993
@author Jorge Alberto
@since 02/10/2019
@version 1.0
@type function
/*/
User Function MT103NFE()

	Local nOpcx := PARAMIXB
	Local nPosCampo := 0

	If ( l103Auto .And. nOpcx == 3 )
		
		nPosCampo := aScan( aAutoCab,{|x| AllTrim( x[1] ) == "F1_TPFRETE" } )
		If nPosCampo > 0
			aNFEDanfe[14] := aAutoCab[nPosCampo][2]
		EndIf

		nPosCampo := aScan( aAutoCab,{|x| AllTrim( x[1] ) == "F1_TPCTE" } )
		If nPosCampo > 0
			aNFEDanfe[18] := aAutoCab[nPosCampo][2]
		EndIf

	EndIf

Return
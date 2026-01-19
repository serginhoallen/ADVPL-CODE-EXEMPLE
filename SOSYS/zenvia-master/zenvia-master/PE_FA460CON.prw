#INCLUDE "PROTHEUS.CH"

//-------------------------------------------------------------------
/*{Protheus.doc} FA460CON
Ponto de entrada na validacao da condição de pagamentos da liquidacao.

@author Marcelo Ferreira
@since 17/05/2017
*/
//-------------------------------------------------------------------
User Function FA460CON()
Local lRet 		:= .T.
Local aLiqCol := Paramixb[1]
Local aLiqHdr := Paramixb[2]

lRet := NumAjus(@aLiqCol, @aLiqHdr)

Return lRet


//-------------------------------------------------------------------
/*{Protheus.doc} NumAjus
Função que Permite ajustar acols e aheader para corrigir  numero de cheque, permitindo a inclusão de titulos na liquidacao com 
Pref+Num+Tipo iguais mas parcelas diferentes

@author Marcelo Ferreira
@since 17/05/2017
*/
//-------------------------------------------------------------------
Static Function NumAjus(aLiqCol, aLiqHdr)
Local lRet		:= .T.
Local nX		:= 0
Local nPosNum	:= 0
Local nNumLiq	:= "" 

Default aLiqCol	:= {}
Default aLiqHdr	:= {} 

nPosNum	:= aScan(aLiqHdr, {|x|  Alltrim(x[2]) == "E1_NUM" } )
If nPosNum > 0

	nNumLiq	:= Soma1( GetMv("MV_ZENLIQ"), TamSx3("E1_NUM")[1] )

	For nX := 1 to Len (aLiqCol)
		If !aCols[nX][ Len(aLiqHdr)+1 ]
			aCols[nX][ nPosNum ] := nNumLiq 
		EndIf
	Next nX
	
	// Guarda último número de liquidação
	SX6->( dbSetOrder(1) )
	If SX6->( dbSeek( xFilial("SX6") + "MV_ZENLIQ" ) ) 
		RecLock("SX6",.F.)
			SX6->X6_CONTEUD := nNumLiq
		msUnlock()
	EndIf	

	oGet:oBrowse:Refresh()
	oGet:Refresh()

EndIf

Return lRet
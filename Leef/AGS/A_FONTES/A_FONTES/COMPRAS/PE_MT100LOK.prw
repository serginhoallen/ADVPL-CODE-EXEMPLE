#include 'rwmake.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑบPrograma  ณPE_Mt100LOk บAutor ณMicrosiga           บ Data ณ  05/11/13  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณPE para valida็ใo do Documento de Entrada                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP 11                                                      บฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function MT100LOK()

	Local lRet       := .t.
	Local aArea	     := GetArea()
	Local nPosOP    := aScan( aHeader, { |x| Alltrim( x[ 2 ] ) == 'D1_OP' } )
	Local nPosOPER    := aScan( aHeader, { |x| Alltrim( x[ 2 ] ) == 'D1_OP_OPER' } )

	//For i := 1 to Len( aCols )
		
		If Alltrim(aCols[n][nPosOP]) <> '' .and. Alltrim(aCols[n][nPosOPER]) == ''
			MsgStop( 'Uma ordem de produ็ใo foi informada, favor informar uma Opera็ใo!', 'Aten็ใo' )
			lRet       := .f.
		EndIf
   //	Next
	
// alterado por Luciano Correa em 31/01/2014, valida็ใo transferida para o PE_MT100TOK.prw
/*
Local aAreaSF4	 := SF4->(GetArea())
Local aAreaSA2	 := SA2->(GetArea())
Local nPosLocal  := aScan( aHeader, { |x| Alltrim( x[ 2 ] ) == 'D1_LOCAL' } )
Local nPosCF     := aScan( aHeader, { |x| Alltrim( x[ 2 ] ) == 'D1_CF' } )
Local nPosTES    := aScan( aHeader, { |x| Alltrim( x[ 2 ] ) == 'D1_TES' } )

//Preciso testar se ้ uma NF de Retorno de Beneficamento.
For i := 1 to Len( aCols )
	
	If !aCols[ i, Len( aHeader )+1 ]

		If Alltrim(aCols[i][nPosCF]) $ "1902/2902/1925/2925" //Se for retorno de Beneficiamento, devemos trocar o local padrใo para o do fornecedor.
			
			SF4->( dbSetOrder( 1 ) )
			SF4->( dbSeek( xFilial( 'SF4' ) + aCols[ i, nPosTES ], .f. ) )
			If SF4->F4_PODER3 <> 'D'
				
				ApMsgStop( 'Retorno de Beneficiamento deve ter Poder de Terceiros com Devolu็ใo. Verifique a TES !', cCadastro )
				lRet := .f.
			EndIf
		EndIf
		
		If lRet
			SA2->( dbSetOrder( 1 ) )
			SA2->( dbSeek( xFilial( 'SA2' ) + cA100For + cLoja, .f. ) )
			If aCols[i][nPosLocal] $ SA2->A2_LOCBN .and. !Alltrim(aCols[i][nPosCF]) $ "1902/2902/1925/2925"
				
				ApMsgStop( 'Local informado para o produto nใo pode ser igual ao local de Retorno de Beneficiamento. Verifique o Local !', cCadastro )
				lRet := .f.
			EndIf
		EndIf
		
	EndIf
	
Next
RestArea(aAreaSF4)
RestArea(aAreaSA2)
*/

RestArea(aArea)

Return( lRet )

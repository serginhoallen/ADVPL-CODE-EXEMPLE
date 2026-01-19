#include 'totvs.ch'

/*/{Protheus.doc} M410GET
Antes de montar tela de alteração de pedidos.
@type function
@author Bruno Silva
@since 17/11/2016
@version 1.0
@return nil, nulo
@see (links_or_references)
/*/ 
User Function M410VIS()



	//MTA410V
	//M410VIS
	Local cNumero := SC5->C5_NUM
	Local aArea := GetArea()
	Local nPosDesc
	Local nPosVlDe
	Local nPosHDesc
	Local nPosHVlDe
	Local nI
//msgalert('M410VIS inicio')
	nPosDesc  := aScan( aHeader, { |x| AllTrim( x[2] ) == "C6_DESCONT" } )
	nPosVlDe  := aScan( aHeader, { |x| AllTrim( x[2] ) == "C6_VALDESC" } )
	nPosHDesc := aScan( aHeader, { |x| AllTrim( x[2] ) == "C6_HDESCON" } )
	nPosHVlDe := aScan( aHeader, { |x| AllTrim( x[2] ) == "C6_HVALDES" } )

	// Atualiza os campos de desconto basedo no que está preenchido em C6_HDESCON C6_HVALDES.
//	If Altera
		For nI := 1 To Len(aCols)
			aCols[nI,nPosDesc] := aCols[nI,nPosHDesc] 
			aCols[nI,nPosVlDe] := aCols[nI,nPosHVlDe]
		Next nI
		If SC6->( MsSeek( xFilial( "SC6" ) + cNumero ) )
			While !SC6->( EOF() ) .AND. SC6->( C6_FILIAL + C6_NUM ) == xFilial( "SC6" ) + cNumero
				If SC6->C6_HVALDES > 0 .And. SC6->C6_HDESCON > 0	
					RecLock("SC6", .F.)			
					SC6->C6_VALDESC := SC6->C6_HVALDES									
					SC6->C6_DESCONT := SC6->C6_HDESCON
					SC6->(MsUnlock())
				Endif
				SC6->( dbSkip() )	
			EndDo			
		Endif
//	Endif	
		
	RestArea(aArea)
//msgalert('M410VIS fim')
Return Nil
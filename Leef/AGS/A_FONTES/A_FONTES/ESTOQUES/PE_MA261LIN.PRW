#include 'rwmake.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑบPrograma  ณNOVO2     บAutor  ณMicrosiga           บ Data ณ  03/11/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณValidacao rotina de transferencia Mod 2                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*
User Function MA261LIN()
Local lRet       := .t.
Local nPosCodOr  := aScan( aHeader, { |x| Alltrim( x[ 2 ] ) == 'D3_COD' } )
//preciso descobrir onde esta o segundo D3_COD,
For i:=nPosCodOr+1 to Len(aHeader)
	If Alltrim(aHeader[i][2]) == 'D3_COD'
		nPosCodDe  := i
		Exit
	EndIf
Next
For i:= 1 to Len(aCols)
	If !aCols[ i, Len( aHeader )+1 ]
		If aCols[i][nPosCodOr] <> aCols[i][nPosCodDe]
			//Alert('Nใo ้ permitido fazer transferencia de produtos diferentes. Verifique a linha => ' + Alltrim(Str(i)) )
			//lRet := .f.
			If Aviso( 'Troca de C๓digo de Produto', ;
						'Existem linhas onde o c๓digo do produto de destino ้ diferente do produto de origem, deseja confirmar a transfer๊ncia ?', { 'Confirmar', 'Cancelar' } ) == 2
				lRet := .f.
			EndIf
		EndIf
	EndIf
Next
Return( lRet )

*/
User Function MA261LIN( )
Local lRet := .T.
Local nLinha := PARAMIXB[1]  // numero da linha do aCols// 'Valida็๕es Adicionais do UsuarioReturn lRet
Local nPosCodOri  := aScan( aHeader, { |x| Alltrim( x[ 1 ] ) == "Prod.Orig."} )
Local nPosCODDes  := aScan( aHeader, { |x| Alltrim( x[ 1 ] ) == "Prod.Destino"} )
lRet := (aCols[nLinha,nPosCODOri] = aCols[nLinha,nPosCODDes])
If !(lRet) .and. !(lAutoma261)
    Alert('Troca de C๓digo de Produto,   o c๓digo do produto de destino ้ diferente do produto de origem')
endif
Return(lRet)	
   
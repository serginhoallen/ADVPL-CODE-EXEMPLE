#include "rwmake.ch"
#include "protheus.ch"

//-----------------------------------------------------------
/*
{Protheus.doc} validates()
Esse Ponto de Entrada altera o filtro realizado na tabela SC9
na Rotina de Geracao das Notas Fiscais de Saida. MATA460A
  
@author SOSYS-Sérgio Simões
@since 08/09/2024
@version 1.0
*/
//-----------------------------------------------------------


user Function validates()

	local cTesD1 := iif(!empty(M->D1_TES), cTes := M->D1_TES, "")
	local cTesC6 := iif(!empty(M->C6_TES), cTes := M->C6_TES, "")
	local cTesC7 := iif(!empty(M->C7_TES), cTes := M->C7_TES, "")
	Local x      := 1
	local cEstD1 := aScan( aHeader, { |x| Alltrim( x[ 2 ] ) == 'D1_LOCAL' } )
	local cEstC6 := aScan( aHeader, { |x| Alltrim( x[ 2 ] ) == 'C6_LOCAL' } )
	local cEstC7 := aScan( aHeader, { |x| Alltrim( x[ 2 ] ) == 'C7_LOCAL' } )
	local cParam := GetMV("DW_TESCOM")

	if !empty(cTesC7) .AND. cTesC7 $ cParam
		ACols[Len(ACols),cEstC7] := "29"
	endif

	if !empty(cTesD1) .AND. cTesD1 $ cParam
		ACols[Len(ACols),cEstD1] := "29"
	endif

	if !empty(cTesC6) .AND. cTesC6 $ cParam
		ACols[Len(ACols),cEstC6] := "29"
	endif

Return .T.

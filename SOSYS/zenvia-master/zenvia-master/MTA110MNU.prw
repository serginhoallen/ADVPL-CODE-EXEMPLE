#INCLUDE "TOTVS.CH"

User Function MTA110MNU()
Local aArea   := GetArea()
Local aRotUsr := {}

//-- O exemplo hipotético abaixo deve ser adaptado para o uso conf. a necessidade do usuário
// aadd(aRotUsr,{'TEXTO DO BOTÃO', COMA100() , 0 , 3,0,NIL})

// aadd( aRotina,{ "Re-Envia WF", U_ZENA030() , 0 , 7, 0, NIL})

RestArea( aArea )

Return (aRotUsr)



User Function MT110VLD()
Local ExpN1    := Paramixb[1]
Local ExpL1    := .T.   

//Validações do Cliente
If ExpN1 == 4  .and.  C1_APROV == "B"

	Alert( " SC ainda nao vista pelo Aprovador. Nao pode alterar " )
	ExpL1 := .F.	

ElseIf  C1_APROV == "R"  .and.  ExpN1 == 4

	Alert( " SC foi rejeitado. Nao podes alterar " )
	ExpL1 := .F.	

EndIf	

Return ExpL1


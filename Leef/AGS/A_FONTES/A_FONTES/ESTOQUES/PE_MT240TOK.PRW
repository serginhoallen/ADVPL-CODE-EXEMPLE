#include 'rwmake.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma  ³PE_MT240TOK ºAutor ³Microsiga           º Data ³  05/03/2014º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³PE para validação do Movimento Interno                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP 11                                                      º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MT240TOK()

Local lRet       := .t.
Local aArea	     := GetArea()

//tratamento para validarmos nao permitir fazer movimentacao sem CC ou OP, exceto casos de apropriação indireta.
If SB1->B1_APROPRI == 'I' .And. SF5->F5_APROPR != "S" //Assim é apropriacao indireta

	If !Empty(M->D3_OP) .or. !Empty(M->D3_CC)
        Alert('Nao é permitido fazer movimentação INDIRETA com OP ou CC!')
		lRet:= .f.
	EndIf

Else

	If Empty(M->D3_OP) .and. Empty(M->D3_CC)
        Alert('Nao é permitido fazer movimentação DIRETA sem OP ou CC!')
		lRet:= .f.
	EndIf
	
EndIf

RestArea(aArea)
Return( lRet )
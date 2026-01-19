#include 'Protheus.ch'

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ F240FIL  ³ Autor ³ Felipe S. Raota       ³ Data ³14/10/2014³±±
±±³ Co Autor ³ Luciana Koch ³					        ³ Data ³06/05/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Unidade   ³ Serra Gaucha     ³Contato ³ luciana.mayolo@totvs.com.br    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ponto de Entrada para filtro no borderô.                   ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Cliente: HDA                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³ Manutencao Efetuada                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³                                               ³±±
±±³              ³  /  /  ³                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function F240FIL()

Local cRet := ""

Do Case
	Case cmodpgto == '01' .OR. cmodpgto == '05'
		cRet+= " Empty(E2_CODBAR) .AND. fBuscaCpo('SA2', 1, xFilial('SA2')+E2_FORNECE+E2_LOJA, 'A2_BANCO') == cport240 "
	Case cmodpgto == '03'
		cRet+= " Empty(E2_CODBAR) .AND. E2_SALDO <= 2999.99 "
		cRet+= " .AND. (!Empty(fBuscaCpo('SA2',1, xFilial('SA2')+E2_FORNECE+E2_LOJA, 'A2_BANCO')) .and. fBuscaCpo('SA2',1, xFilial('SA2')+E2_FORNECE+E2_LOJA, 'A2_BANCO') != cport240) "
	Case cmodpgto == '13'
		cRet+= " !Empty(E2_CODBAR) .AND. Len(Alltrim(E2_CODBAR)) >= 48 "
	Case cmodpgto == '30'
		cRet+= " !Empty(E2_CODBAR) .AND. Left(E2_CODBAR, 3) == cport240 "
	Case cmodpgto == '31'
		cRet+= " !Empty(E2_CODBAR) .AND. Left(E2_CODBAR, 3) != cport240 "
	Case cmodpgto == '41' 
		cRet+= " Empty(E2_CODBAR) .AND. E2_SALDO >= 3000.00 "
		cRet+= " .AND. (!Empty(fBuscaCpo('SA2',1, xFilial('SA2')+E2_FORNECE+E2_LOJA, 'A2_BANCO')) .and. fBuscaCpo('SA2',1, xFilial('SA2')+E2_FORNECE+E2_LOJA, 'A2_BANCO') != cport240 ) "
	Case cmodpgto == '43'
		cRet+= " Empty(E2_CODBAR) .AND. E2_SALDO >= 3000.00 "
		cRet+= " .AND. (!Empty(fBuscaCpo('SA2',1, xFilial('SA2')+E2_FORNECE+E2_LOJA, 'A2_BANCO')) .and. fBuscaCpo('SA2',1, xFilial('SA2')+E2_FORNECE+E2_LOJA, 'A2_BANCO') != cport240 ) "
		cRet+= " .AND. fBuscaCpo('SA2',1, xFilial('SA2')+E2_FORNECE+E2_LOJA, 'A2_CGC') == SM0->M0_CGC "
EndCase

Return cRet

#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  CT030GRA    ºAutor  ³Rafael Siqueira     º Data ³  29/09/15  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de entrada apos a inclusão de um centro de custo    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBA030                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function CT030GRI()


/** Diego Bueno - 04/02/2016 - Inutilizado pois a amarracao ser por Grupo de Produto X Grupo de Centro de Custos *****

if GETMV("MV_CT030GR",,.F.) // uasda para alimentar o cadastro da tabela sz5 que amarra cc x conta contabil x produto  -- Rafael Siqueira 29-09-15
	
	_cCcusto := CTT->CTT_CUSTO
	
	dbSelectArea("SB1")
	dbSetOrder(1)
	
	SB1->(dbgotop())
	
	while ! SB1->(eof())
				
		if empty(alltrim(Posicione("SZ5",2,xFilial("SZ5")+SB1->B1_COD+_cCcusto,"Z5_COD"))) .and. SB1->B1_MSBLQL <> '1' .and. CTT->CTT_BLOQ == '2' .and. CTT->CTT_CLASSE == '2' .and. empty(alltrim(CTT->CTT_DTEXIS))
			reclock("SZ5",.T.)
			
			SZ5->Z5_COD := SB1->B1_COD
			SZ5->Z5_CC  := _cCcusto
			
	   		msunlock()
		endif
		
		
		SB1->(dbskip())
	enddo
	
endif

*/

return()
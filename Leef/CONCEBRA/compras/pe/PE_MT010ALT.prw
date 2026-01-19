#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  MT010ALT    ºAutor  ³Rafael Siqueira     º Data ³  29/09/15  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de entrada apos a alteração de um produto 	 	      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATA110                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MT010ALT()

/** Diego Bueno - 04/02/2016 - Inutilizado pois a amarracao ser por Grupo de Produto X Grupo de Centro de Custos *****

if GETMV("MV_MT010IN",,.F.) // uasda para alimentar o cadastro da tabela sz5 que amarra cc x conta contabil x produto  -- Rafael Siqueira 29-09-15
	
	_ccodprodut := sb1->b1_cod
	
	dbSelectArea("CTT")
	dbSetOrder(1)
	
	CTT->(dbgotop())
	
	while ! CTT->(eof())
		
		if CTT->CTT_BLOQ == '2' .and. CTT->CTT_CLASSE == '2' .and. empty(alltrim(CTT->CTT_DTEXSF)) .and. empty(alltrim(Posicione("SZ5",2,xFilial("SZ5")+_ccodprodut+CTT->CTT_CUSTO,"Z5_COD")))
			reclock("SZ5",.T.)
			
			SZ5->Z5_COD    := _ccodprodut
			SZ5->Z5_CC     := CTT->CTT_CUSTO
			SZ5->Z5_DESCPRO:= SUBSTR(SB1->B1_DESC,1,50)
			SZ5->Z5_DESCCC := CTT->CTT_DESC01
			SZ5->Z5_GRPPROD:= SB1->B1_GRUPO
			SZ5->Z5_DESGRP := POSICIONE("SBM",1,xFilial("SBM")+SB1->B1_GRUPO,"BM_DESC")
			
			msunlock()
		endif
		
		CTT->(dbskip())
	enddo
	
endif
*/   

return()
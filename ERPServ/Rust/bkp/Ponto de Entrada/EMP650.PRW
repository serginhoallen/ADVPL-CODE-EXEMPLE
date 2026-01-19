#INCLUDE "RWMAKE.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ EMP650   ºAutor  ³ ROGERIO AP DA SILVAº Data ³  20/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ P.E. executado antes tela de alteração de empenho.         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ RUST/RESINAR                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function EMP650()
LOCAL _nPosQuant  := aScan(aHeader,{|x| AllTrim(x[2])=="D4_QUANT"})
LOCAL _nPosCod    := aScan(aHeader,{|x| AllTrim(x[2])=="G1_COMP"})
LOCAL _nPosTrt    := aScan(aHeader,{|x| AllTrim(x[2])=="G1_TRT"})

LOCAL WI          := 0
if sc2->c2_destina $ "PE"
	FOR WI := 1 TO LEN(ACOLS)
		sb1->(dbseek(xfilial("SB1")+SC2->C2_PRODUTO))
		if sc2->c2_quant > 200
			aCols[WI,nPosQuant]    := aCols[WI,nPosQuant] + (aCols[WI,nPosQuant] / 100 * sb1->b1_xperda)
		else
			// apontar no sg1 para este componente e calcular sobre mais 1 kilo
			sg1->(dbseek(xfilial("SG1") + SC2->C2_PRODUTO + aCols[WI,_nPosCod] + aCols[WI,_nPosTRT] ))
			if sb1->b1_xperda > 0
				aCols[WI,nPosQuant]    := SC2->C2_QUANT / 100 * sg1->g1_quant //aCols[WI,nPosQuant] + (1 / 100 * sg1->g1_quant) // perda dupla
			endif
		endif
	NEXT
endif
Return

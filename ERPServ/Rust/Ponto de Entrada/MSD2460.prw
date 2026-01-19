#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 19/11/99


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MSD2460   ºAutor  ³Rogerio Silva       º Data ³  01/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ P.E. apos gravacao do SD2                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


User Function MSD2460()        // incluido pelo assistente de conversao do AP5 IDE em 19/11/99

if sm0->m0_codigo = '02'
	if sc6->c6_embl	<> '  '

		// novo inicio
		IF SUBSTR(sd2->d2_cod ,1,2)$'.91.'
			SB1->(DBSEEK(XFILIAL("SB1")+sd2->d2_cod ))
			SG1->(DBSEEK(XFILIAL("SG1")+sd2->d2_cod ))
			WHILE SG1->G1_COD = sd2->d2_cod
				SB1->(DBSEEK(XFILIAL("SB1")+SG1->G1_COMP))
				DO CASE
					CASE SB1->B1_XCOMP="A"
						embal1 := sc6->c6_embl
						DBSELECTAREA("SZ9")
						DBSETORDER(5)
						for x := 1 to sc6->c6_xemblib
							//MSGALERT("4")
							IF dbseek(xfilial("SZ9")+SG1->G1_COMP+EMBAL1+space(9))
								//MSGALERT("5")
								RECLOCK("SZ9",.F.)
								Z9_NFISCAL := (SD2->D2_DOC + SD2->D2_SERIE)
								MSUNLOCK()
								DBCOMMIT()
							endif
						next
						DBSELECTAREA("SD2")
					CASE SB1->B1_XCOMP="B"
						//MSGALERT("6")
						embal2 := sc6->c6_embl2
						DBSELECTAREA("SZ9")
						DBSETORDER(5)
						for x := 1 to sc6->c6_xemblib
							//MSGALERT("7")
							IF dbseek(xfilial("SZ9")+SG1->G1_COMP+EMBAL2+space(9))
								//MSGALERT("8")
								RECLOCK("SZ9",.F.)
								Z9_NFISCAL := (SD2->D2_DOC + SD2->D2_SERIE)
								MSUNLOCK()
								DBCOMMIT()
							endif
						next
						DBSELECTAREA("SD2")
					OTHERWISE
						//MSGALERT("9")
						embal1 := sc6->c6_embl
						DBSELECTAREA("SZ9")
						DBSETORDER(5)
						for x := 1 to sc6->c6_xemblib
							//MSGALERT("10")
							IF dbseek(xfilial("SZ9")+SG1->G1_COMP+EMBAL1+space(9))
								//MSGALERT("11")
								RECLOCK("SZ9",.F.)
								Z9_NFISCAL := (SD2->D2_DOC + SD2->D2_SERIE)
								MSUNLOCK()
								DBCOMMIT()
							endif
						next
						DBSELECTAREA("SD2")
				ENDCASE
				SG1->(DBSKIP())
			END
		ENDIF
		// se for diferente de 91
		IF SUBSTR(sd2->d2_cod ,1,2)<>'91'
			//MSGALERT("12")
			SB1->(DBSEEK(XFILIAL("SB1")+sd2->d2_cod ))
			embal1 := sc6->c6_embl
			DBSELECTAREA("SZ9")
			DBSETORDER(5)
			for x := 1 to sc6->c6_xemblib
				//MSGALERT("13")
				IF dbseek(xfilial("SZ9")+sd2->d2_cod+EMBAL1+space(9))
					//MSGALERT("14")
					RECLOCK("SZ9",.F.)
					Z9_NFISCAL := (SD2->D2_DOC + SD2->D2_SERIE)
					MSUNLOCK()
					DBCOMMIT()
				endif
			next
			DBSELECTAREA("SD2")
		ENDIF
		// novo fim
	endif
endif
RETURN




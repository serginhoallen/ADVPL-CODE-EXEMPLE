#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 19/11/99
User Function MSD2460()        // incluido pelo assistente de conversao do AP5 IDE em 19/11/99

if sm0->m0_codigo = '02'
	if sc6->c6_embl	<> '  '
		SF4->(DBSEEK(XFILIAL("SF4")+SD2->D2_TES))
		DBSELECTAREA("SD2")
		RECLOCK("SD2",.F.)
		
		D2_TOTAL    := SC6->C6_PREMB1 * SC6->C6_XEMBLIB
		
		D2_BASEIMP5 := SC6->C6_PREMB1 * SC6->C6_XEMBLIB
		D2_BASEIMP6 := SC6->C6_PREMB1 * SC6->C6_XEMBLIB
		
		D2_BASEIPI  := (SC6->C6_PREMB1 * SC6->C6_XEMBLIB)
		D2_VALIPI   := (SC6->C6_PREMB1 * SC6->C6_XEMBLIB) / 100 * D2_IPI
		
		D2_BASEICM  := SC6->C6_PREMB1 * SC6->C6_XEMBLIB + IIF(SF4->F4_INCIDE="N",0,(SC6->C6_PREMB1 * SC6->C6_XEMBLIB) / 100 * D2_IPI)
		D2_VALICM   := (SC6->C6_PREMB1 * SC6->C6_XEMBLIB + IIF(SF4->F4_INCIDE="N",0,(SC6->C6_PREMB1 * SC6->C6_XEMBLIB) / 100 * D2_IPI)) / 100 *  D2_PICM
		
		MSUNLOCK()
		DBCOMMIT()
		
		RECLOCK("SD2",.F.)
		D2_BASEICM  := D2_TOTAL + IIF(SF4->F4_INCIDE="N",0,D2_VALIPI)
		D2_VALBRUT  := D2_TOTAL + D2_VALIPI  //SC6->C6_PREMB1 * SC6->C6_XEMBLIB + (SC6->C6_PREMB1 * SC6->C6_XEMBLIB) / 100 * D2_IPI
		MSUNLOCK()
		DBCOMMIT()
		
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

User Function MTASF2()        // incluido pelo assistente de conversao do AP5 IDE em 19/11/99
if sm0->m0_codigo = '02'
	VALMERC := 0
	VALBRUT := 0
	VALFAT  := 0
	
	BASEICM := 0
	VALICM  := 0
	
	BASEIPI := 0
	VALIPI  := 0
	
	
	
	DBSELECTAREA("SD2")
	DBSETORDER(3)
	IF DBSEEK(XFILIAL("SD2")+SF2->(F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA))
		
		SC6->(DBSEEK(XFILIAL("SC6")+SD2->(D2_PEDIDO+D2_ITEMPV+D2_COD)))
		if sc6->c6_embl	<> '  '
			
			WHILE SF2->(F2_DOC+F2_SERIE) = SD2->(D2_DOC+D2_SERIE) .AND. .NOT. EOF()
				VALMERC += SD2->D2_TOTAL
				VALBRUT += SD2->D2_VALBRUT
				BASEICM += SD2->D2_BASEICM
				VALICM  += SD2->D2_VALICM
				BASEIPI += SD2->D2_BASEIPI
				VALIPI  += SD2->D2_VALIPI
				DBSELECTAREA("SD2")
				DBSKIP()
			END
			
			DBSELECTAREA("SF2")
			RECLOCK("SF2",.F.)
			F2_VALMERC := VALMERC
			F2_VALBRUT := VALBRUT
			F2_BASEICM := BASEICM
			F2_VALICM  := VALICM
			F2_BASEIPI := BASEIPI
			F2_VALIPI  := VALIPI
			MSUNLOCK()
			DBCOMMIT()
			
		ENDIF
		
	endif
endif
RETURN

User Function m460fim()

Local _nAmb := GetArea()
Local _aAreaSE1

if sm0->m0_codigo = '02'
	DBSELECTAREA("SF2")
	RECLOCK("SF2",.F.)
	F2_VALFAT := F2_VALBRUT
	MSUNLOCK()
	DBCOMMIT()
	// ********* Reposiciona o SE1
	dbSelectArea("SE1")
	_aAreaSE1 := GetArea()
	VALORACUM  := 0
	TITATUAL   := SF2->F2_SERIE+SF2->F2_DOC
	DbSetOrder(1)
	dbseek(xfilial("SE1")+SF2->F2_SERIE+SF2->F2_DOC,.T.)
	WHILE TITATUAL = E1_PREFIXO + E1_NUM
		VALORACUM  +=   SE1->E1_VALOR
		DBSKIP()
	END
	IF  VALORACUM <> SF2->F2_VALFAT
		DIF := (SF2->F2_VALFAT -  VALORACUM)
		IF dbseek(xfilial("SE1")+SF2->F2_SERIE+SF2->F2_DOC,.T.)
			RECLOCK("SE1",.F.)
			SE1->E1_VALOR    := E1_VALOR + DIF
			SE1->E1_SALDO    := SE1->E1_VALOR
			SE1->E1_VLCRUZ   := SE1->E1_VALOR
			MSUNLOCK()
			DBCOMMIT()
		Endif
	ENDIF
	RestArea(_aAreaSE1)
	
	RestArea(_nAmb)
endif
Return

user function msd2520()
if sm0->m0_codigo = '02'
	DBSELECTAREA("SZ9")
	DBSETORDER(4)
	IF dbseek(xfilial("SZ9")+sd2->d2_doc+sd2->d2_serie)
		while (xfilial("SZ9")+sd2->(d2_doc+d2_serie)) = (xfilial("SZ9")+sz9->z9_nfiscal)
			RECLOCK("SZ9",.F.)
			Z9_NFISCAL := space(9)
			MSUNLOCK()
			DBCOMMIT()
			dbskip()
		end
	endif
endif
return

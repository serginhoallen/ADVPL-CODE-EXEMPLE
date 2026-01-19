#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 19/11/99
User Function MSD2460()        // incluido pelo assistente de conversao do AP5 IDE em 19/11/99
	DBSELECTAREA("SD2")
	RECLOCK("SD2",.F.)
	D2_TOTAL    := SC6->C6_PREMB1 * SC6->C6_XEMBLIB
	D2_BASEIMP5 := SC6->C6_PREMB1 * SC6->C6_XEMBLIB
	D2_BASEIMP6 := SC6->C6_PREMB1 * SC6->C6_XEMBLIB
	MSUNLOCK()
	DBCOMMIT()
RETURN

User Function MTASF2()        // incluido pelo assistente de conversao do AP5 IDE em 19/11/99
	VALMERC := 0
	INCLUIPI := .F.
	PICM := 18
    DBSELECTAREA("SD2")
    DBSETORDER(3)
    IF DBSEEK(XFILIAL("SD2")+SF2->(F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA))
       WHILE SF2->(F2_DOC+F2_SERIE) = SD2->(D2_DOC+D2_SERIE) .AND. .NOT. EOF()
       		VALMERC += SD2->D2_TOTAL
       		PICM := D2_PICM
       		DBSELECTAREA("SF4")
       		IF INCLUIPI = .F.
	       		IF DBSEEK(XFILIAL("SF4")+SD2->D2_TES)
	       		   INCLUIPI := IIF(SF4->F4_INCIDE="N",.F.,.T.)
	       		ENDIF
       		ENDIF
       		DBSELECTAREA("SD2")
       		DBSKIP()
       END
    ENDIF
	
	DBSELECTAREA("SF2")
	RECLOCK("SF2",.F.)
   	F2_VALMERC := VALMERC
	F2_VALICM := (F2_BASEICM / 100 * PICM)
	MSUNLOCK()
	DBCOMMIT()

	RECLOCK("SF2",.F.)
//   	F2_VALFAT := VALMERC+SF2->F2_VALIPI+SF2->F2_SEGURO+SF2->F2_FRETE
    F2_BASEICM := VALMERC+IIF(INCLUIPI,SF2->F2_VALIPI,0)
	MSUNLOCK()
	DBCOMMIT()

RETURN

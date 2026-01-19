#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "REPORT.CH"
#include "rwmake.ch"
///  ESTE Ponto de entrada é ´compilado em todos os RPO  ambientes 
User Function M460FIM()
	Local aArea :=getArea()
	AjustaC6()
	InfoSD2()
	restarea(aArea)
return(.t.)

static function AjustaC6
	Local aGtD2C6 := getarea()
	Local cDescri :=''
	dbSelectArea("SD2")
	SD2->(dbSetOrder(3))
	SD2->(dbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA))
	conout("Nota fiscal " +SF2->F2_DOC+" "+SF2->F2_SERIE+" " +SF2->F2_CLIENTE+"/"+SF2->F2_LOJA )
	WHILE SD2->(D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA)==xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA .AND. !(SD2->(EOF()))
		cDescri:=Alltrim(Posicione("SC6",1,xFilial("SC6")+SD2->D2_PEDIDO+SD2->D2_ITEMPV+SD2->D2_COD,"C6_DESCRI"))+" R$ "+Transform(SD2->D2_TOTAL,"@e 999,999,999.99")+CHR(10)+CHR(13)
		SC6->(Dbsetorder(1))
		if SC6->(DbSeek(SC6->(xFilial("SC6")+SD2->D2_PEDIDO+SD2->D2_ITEMPV+SD2->D2_COD)))
			if !((" R$ "+Transform(SD2->D2_TOTAL,"@e 999,999,999.99")) $ upper(alltrim(SC6->C6_DESCRI)))
				conout("C6 - ITEM PV "+D2_ITEMPV+" -> Descricao =  "+ SC6->C6_DESCRI)
				if SC6->(RecLock("SC6", .f. ))
					conout("C6 - ITEM PV "+D2_ITEMPV+" Alterando .... ")
					//SC6->C6_DESCRI := cDescri
				endif
				SC6->(MSUNLOCK())
				conout("C6 - ITEM PV "+D2_ITEMPV+" Nova Descricao =  "+ SC6->C6_DESCRI)
			endif
		endif
		SD2->(dbskip())
	Enddo
	restarea(aGtD2C6)
return


//--------------------------------------
// Grava informações do pedido nos Itens
// da nota
//--------------------------------------

Static Function InfoSD2()
	Local lC6CC :=iif(SC6->(FieldPos("C6_CC")) > 0,.T.,.F.)
	Local lC6CCUSTO :=iif(SC6->(FieldPos("C6_CCUSTO")) > 0,.T.,.F.)

	cQuery := " UPDATE "+ RetSqlName( 'SD2' )+" SET "
	If SD2->(FieldPos("D2_CLORCD")) > 0 .and. SC6->(FieldPos("C6_CLORCD")) > 0
		cQuery += " D2_CLORCD=C6_CLORCD,  "
	EndIf
	If SD2->(FieldPos("D2_CLORCC")) > 0 .and. SC6->(FieldPos("C6_CLORCC")) > 0
		cQuery += " D2_CLORCC=C6_CLORCC,  "
	endif
	If SD2->(FieldPos("D2_OPERC")) > 0 .and. SC6->(FieldPos("C6_OPERC")) > 0
		cQuery += " D2_OPERC=C6_OPERC,    "
	endif
	If SD2->(FieldPos("D2_OPERD")) > 0 .and. SC6->(FieldPos("C6_OPERD")) > 0
		cQuery += " D2_OPERD=C6_OPERD,    "
	endif
	If SD2->(FieldPos("D2_EC10C")) > 0 .and. SC6->(FieldPos("C6_EC10C")) > 0
		cQuery += " D2_EC10C=C6_EC10C,    "
	endif
	If SD2->(FieldPos("D2_EC10D")) > 0 .and. SC6->(FieldPos("C6_EC10D")) > 0
		cQuery += " D2_EC10D=C6_EC10D,    "
	endif
	If SD2->(FieldPos("D2_EC09CR")) > 0 .and. SC6->(FieldPos("C6_EC09CR")) > 0
		cQuery += " D2_EC09CR=C6_EC09CR,  "
	endif
	If SD2->(FieldPos("D2_EC09DB")) > 0 .and. SC6->(FieldPos("C6_EC09DB")) > 0
		cQuery += " D2_EC09DB=C6_EC09DB,  "
	endif
	If SD2->(FieldPos("D2_EC08CR")) > 0 .and. SC6->(FieldPos("C6_EC08CR")) > 0
		cQuery += " D2_EC08CR=C6_EC08CR,  "
	endif
	If SD2->(FieldPos("D2_EC08DB")) > 0 .and. SC6->(FieldPos("C6_EC08DB")) > 0
		cQuery += " D2_EC08DB=C6_EC08DB,  "
	endif
	If SD2->(FieldPos("D2_EC07CR")) > 0 .and. SC6->(FieldPos("C6_EC07CR")) > 0
		cQuery += " D2_EC07CR=C6_EC07CR,  "
	endif
	If SD2->(FieldPos("D2_EC07DB")) > 0 .and. SC6->(FieldPos("C6_EC07DB")) > 0
		cQuery += " D2_EC07DB=C6_EC07DB,  "
	endif
	If SD2->(FieldPos("D2_EC06CR")) > 0 .and. SC6->(FieldPos("C6_EC06CR")) > 0
		cQuery += " D2_EC06CR=C6_EC06CR,  "
	endif
	If SD2->(FieldPos("D2_EC06DB")) > 0 .and. SC6->(FieldPos("C6_EC06DB")) > 0
		cQuery += " D2_EC06DB=C6_EC06DB,  "
	endif
	If SD2->(FieldPos("D2_EC05CR")) > 0 .and. SC6->(FieldPos("C6_EC05CR")) > 0
		cQuery += " D2_EC05CR=C6_EC05CR,  "
	endif
	If SD2->(FieldPos("D2_EC05DB")) > 0 .and. SC6->(FieldPos("C6_EC05DB")) > 0
		cQuery += " D2_EC05DB=C6_EC05DB,  "
	endif
	If SD2->(FieldPos("D2_CLVL")) > 0 .and. SC6->(FieldPos("C6_CLVL")) > 0
		cQuery += " D2_CLVL  =C6_CLVL,    "
	endif
	If SD2->(FieldPos("D2_ITEMCC")) > 0 .and. SC6->(FieldPos("C6_ITEMCC")) > 0
		cQuery += " D2_ITEMCC=C6_ITEMCC,  "
	endif
	If SD2->(FieldPos("D2_UNIORC")) > 0 .and. SC6->(FieldPos("C6_UNIORC")) > 0
		cQuery += " D2_UNIORC=C6_UNIORC,   "
	endif
	// Incluido por Assis - 15/03/21 -  50321 Uptd 16/03/21
	If SD2->(FieldPos("D2_CCUSTO")) > 0 .and. SC6->(FieldPos("C6_CCUSTO")) > 0
		if (lC6CCUSTO .and. lC6CC)
			cQuery += "D2_CCUSTO= case when C6_CCUSTO is null then ' ' else C6_CC "
		else
			cQuery += "D2_CCUSTO= case when C6_CCUSTO is null then ' ' else C6_CCUSTO "
		endif
			/*
			if SC6->(FieldPos("C6_CC")) > 0
                cQuery += "case when C6_CC <> '' then C6_CC else ''  " 
			endif		   
			*/
		cQuery += "end "
		cQuery += " ,  "
	endif
	// ***** Fim -  Incluido por Assis - 15/03/21 -  50321  Updt 16/03/21   - Updt 09/04/21-Unificado para todos os rpo´s(BR/US/MX)
	// Tratamento no caso do ultimo caracter seja uma Virgula
	if right(alltrim(cQuery),1)=','
		cQuery:=alltrim(cQuery)
		cQuery:=left(cQuery,(len(cQuery)-1))+' '
	EndIf
	cQuery += " FROM "		+ RetSqlName( 'SD2' )+" D2 "
	cQuery += " INNER JOIN "+ RetSqlName( 'SC6' )+" C6 ON  (D2.D2_PEDIDO = C6.C6_NUM   AND D2.D2_CLIENTE    =C6.C6_CLI     AND "
	cQuery += "						   						D2.D2_LOJA   = C6.C6_LOJA  AND D2.D2_FILIAL     =C6.C6_FILIAL  AND "
	cQuery += "						   						D2.D2_ITEMPV = C6.C6_ITEM  AND D2.D2_COD        =C6.C6_PRODUTO AND "
	cQuery += "												C6.D_E_L_E_T_<>'*') "
	cQuery += " WHERE "
	cQuery += "     D2.D2_FILIAL  ='"	+xFilial('SD2')		+ "'"
	cQuery += " AND D2.D2_DOC     ='"	+SF2->F2_DOC		+ "'"
	cQuery += " AND D2.D2_SERIE   ='"	+SF2->F2_SERIE		+ "'"
	cQuery += " AND D2.D2_CLIENTE ='"	+SF2->F2_CLIENTE	+ "'"
	cQuery += " AND D2.D2_LOJA    ='"	+SF2->F2_LOJA		+ "'"
	cQuery += " AND D2.D_E_L_E_T_ <> '*' "
	memowrit("qrym460fimmx.txt",cQuery)
	nRet:=TcSqlExec(cQuery)

	If nRet<>0
		Alert(TCSQLERROR())
	End
Return


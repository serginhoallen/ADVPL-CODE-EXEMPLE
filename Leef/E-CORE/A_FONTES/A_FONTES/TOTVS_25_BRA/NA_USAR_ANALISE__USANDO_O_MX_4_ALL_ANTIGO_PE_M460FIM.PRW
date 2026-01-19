#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "REPORT.CH"
#include "rwmake.ch"

User Function M460FIM()
	Local aArea :=getArea()
	InfoSD2()
	restarea(aArea)
return(.t.)

//--------------------------------------
// Grava informações do pedido nos Itens
// da nota
//--------------------------------------

Static Function InfoSD2()
	Local lC6CC :=iif(SC6->(FieldPos("C6_CC")) > 0,.T.,.F.)
	Local lC6CCUSTO :=iif(SC6->(FieldPos("C6_CCUSTO")) > 0,.T.,.F.)

	cQuery := " UPDATE "+ RetSqlName( 'SD2' )+" SET "
	cQuery += " D2_CLORCD=C6_CLORCD,  "
	cQuery += " D2_CLORCC=C6_CLORCC,  "
	cQuery += " D2_OPERC=C6_OPERC,    "
	cQuery += " D2_OPERD=C6_OPERD,    "
	cQuery += " D2_EC10C=C6_EC10C,    "
	cQuery += " D2_EC10D=C6_EC10C,    "
	cQuery += " D2_EC09CR=C6_EC09CR,  "
	cQuery += " D2_EC09DB=C6_EC09DB,  "
	cQuery += " D2_EC08CR=C6_EC08CR,  "
	cQuery += " D2_EC08DB=C6_EC08DB,  "
	cQuery += " D2_EC07CR=C6_EC07CR,  "
	cQuery += " D2_EC07DB=C6_EC07DB,  "
	cQuery += " D2_EC06CR=C6_EC06CR,  "
	cQuery += " D2_EC06DB=C6_EC06DB,  "
	cQuery += " D2_EC05CR=C6_EC05CR,  "
	cQuery += " D2_EC05DB=C6_EC05DB,  "
	cQuery += " D2_CLVL  =C6_CLVL,    "
	cQuery += " D2_ITEMCC=C6_ITEMCC,  "
	cQuery += " D2_UNIORC=C6_UNIORC,   "
	// Incluido por Assis - 15/03/21 -  50321 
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
//     	   cQuery += " ,  "
	endif   
	// ***** Fim -  Incluido por Assis - 15/03/21 -  50321   

	/*Retirado devido ao bug do CC nao ir do pedido a nota
	  Pois o campo definido não é C6_CCUSTO e sim C6_CC
	  Chamado: 47170
	  Diognes Barazzutti
	*/
	//cQuery += " D2_CCUSTO=C6_CCUSTO   "
	//cQuery += " D2_CCUSTO=C6_CC   "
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
memowrit("c:\temp\QRYMA460fimD2C6.txt",cQuery)
	nRet:=TcSqlExec(cQuery)
	If nRet<>0
		Alert(TCSQLERROR())
	End
	
Return

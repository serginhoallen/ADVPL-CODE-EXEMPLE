#include "protheus.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MTA175MNU ºAutor  ³Fabricio Cargnin    º Data ³  06/06/19   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para corrigir erro                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MTA175MNU()
*************************

Aadd(aRotina,{"Alt.Tp CQ p/Materiais","U_VD175MAN()",0,2})

Return


User Function VD175MAN()
************************
Local cQuery

If SD7->D7_LIBERA=="S"
	Alert("Produto já liberado. Verifique!")
Endif
	
If Aviso("Troca de Tipo CQ","Confirma troca de tipo de CQ para Materiais para essa inspeção?",{'Sim','Não'})==1
	
	If SD7->D7_TIPOCQ='Q'
		
		cQuery := "      SELECT QEK_NUMSEQ "
		cQuery += "           FROM "+RetSqlTab("QEK")
		cQuery += "           WHERE  "+RetSqlCond("QEK")
		cQuery += "           AND  QEK_NUMSEQ ='"+SD7->D7_NUMSEQ+"'  "
		
		If Select("QRYQEK") > 0
			dbSelectARea("QRYQEK")
			dbCloseArea()
		Endif
		
		DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"QRYQEK",.T.,.F.)
		
		If QRYQEK->(EOF())
			Reclock("SD7",.F.)
			SD7->D7_TIPOCQ:="M"
			SD7->(MSUnlock())
		Else
			Alert("Não é possivel realizar a troca para materiais de uma inspeção que gerou movimentos para Inspeção de Entrada. Libere este item pelo módulo de Inspeção de Entrada.")
		Endif
		
		dbSelectARea("QRYQEK")
		dbCloseArea()
		
	Else
		Alert("Tipo de liberação já é Materiais. Verifique...")
	Endif
Endif

Return

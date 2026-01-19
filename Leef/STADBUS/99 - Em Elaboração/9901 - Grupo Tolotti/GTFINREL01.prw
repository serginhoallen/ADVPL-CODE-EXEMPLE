#Include "TOTVS.ch"
// Funções acessórias para auxílio nos relatórios personalizáveis do módulo financeiro

USER FUNCTION	GTFINREL01(cFunRel,cCellRet,cCell1,cell2)
Local cRet	:=	""
Local aArea := GetArea()
DO CASE
	//	P/ Extrato Bancário:
	CASE	cFunRel	==	'FINR470'
		Do Case
			Case	cCellRet	==	'A5'
				dbSelectArea("SED")
				dbSetOrder(1)
				dbGoTop()
				If	dbSeek(xFilial("SED") + cCell1,.F.)
					cRet	:=	ED_DESCRIC
				EndIf
			Case	cCellRet	==	'AA'
				cRet	:=	SE5->E5_HISTOR
		EndCase
ENDCASE

RestArea(aArea)

RETURN(cRet)
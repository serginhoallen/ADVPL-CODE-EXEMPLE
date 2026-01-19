#include "rwmake.ch"
User Function MT100CLA

Local aArea := GetArea()

dbSelectarea('SD1');dbSetorder(1)
dbSeek(xFilial('SD1')+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA,.T.)
while !eof() .and. xFilial('SD1')+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA == SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA

	dbSelectArea('SB1');dbSetorder(1)
	dbSeek(xFilial('SB1')+SD1->D1_COD)
	
	reclock('SD1',.F.)
	SD1->D1_DESCPRO := IIF(EMPTY(SD1->D1_DESCPRO),SUBSTR(SB1->B1_DESC,1,50),SD1->D1_DESCPRO)
	SD1->D1_CONTA	:= IIF(EMPTY(SD1->D1_CONTA),SB1->B1_CONTA,SD1->D1_CONTA)
	SD1->D1_CC		:= IIF(EMPTY(SD1->D1_CC),SB1->B1_CC,SD1->D1_CC)
	SD1->D1_LOCAL	:= IIF(EMPTY(SD1->D1_LOCAL),SB1->B1_LOCPAD,SD1->D1_LOCAL)
///	SD1->D1_CLVL	:= IIF(EMPTY(SD1->D1_CLVL),SB1->B1_FILIAL,SD1->D1_CLVL) /// Correção Fabricio 21/11/2017
	SD1->D1_CLVL	:= IIF(EMPTY(SD1->D1_CLVL),SD1->D1_FILIAL,SD1->D1_CLVL)
	msUnlock('SD1')
	
	dbSelectarea('SD1')
	dbSkip()

end

RestArea(aArea)

return
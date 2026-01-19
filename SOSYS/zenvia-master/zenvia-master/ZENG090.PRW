#Include 'Totvs.ch'
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"


User Function ZENG090()                        

Local cBorIni:=ALLTRIM(MV_PAR01)   
Local cBorFin:=ALLTRIM(MV_PAR02)


cQuery := "SELECT E1_PORTADO, E1_AGEDEP, E1_CONTA "
cQuery += " FROM "+RetSqlName('SE1')+" SE1 "
cQuery += " WHERE E1_FILIAL = '"+xFilial("SE1")+"' "
cQuery += "  AND E1_NUMBOR BETWEEN '"+cBorIni+"' AND '"+cBorFin+"'
cQuery += "  AND D_E_L_E_T_ <> '*' "
cQuery	:= ChangeQuery(cQuery)
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TE1B", .F., .T.)

MV_PAR05  :=TE1B->E1_PORTADO
mv_ch5    :=TE1B->E1_PORTADO
MV_PAR06  :=TE1B->E1_AGEDEP
mv_ch6    :=TE1B->E1_AGEDEP
MV_PAR07  :=TE1B->E1_CONTA
mv_ch7    :=TE1B->E1_CONTA

TE1B->( DbCloseArea() )

Return .t.



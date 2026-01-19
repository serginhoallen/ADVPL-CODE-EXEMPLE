#include "protheus.ch"

User Function DLV001WH()
************************
Local cCompQuery:=""
Local cCodUser:=ParamIXB[1]

cCompQuery:=" AND ( D12_ORIGEM<>'SC9' OR 
cCompQuery+="      ( ISNULL((SELECT ZCD_USUARI FROM "+RetSqlTab("ZCD")+" WHERE "+RetSqlCond("ZCD")+" AND ZCD_DOC=D12_DOC ),'ZZZZZZ') IN ('ZZZZZZ','"+cCodUser+"') ) OR "
 cCompQuery+="      ( D12_ORIGEM='SC9' AND D12_RECHUM='"+cCodUser+"') ) "

Return cCompQuery


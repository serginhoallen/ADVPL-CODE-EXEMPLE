#include "protheus.ch"
#include "topconn.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FB101LOJ  ºAutor  ³Lucas Rodrigues     º Data ³  03/12/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina para preencher o km inicial com o valor do ultimo kmº±±
±±º          ³ informado para aquele carro.                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±d±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*/{Protheus.doc} FB101LOJ
Rotina para preencher o km inicial com o valor do ultimo km informado para aquele carro. 
@type function
@author TOTVSRS - Lucas Rodrigues
@since 03/12/2012
@version 1.0
@return nKMFim, KM final.
@table SC5
/*/

User Function FB101LOJ()

Local cQuery := ""
Local nKMFim := 0
Local _dData := "" 
Local Ali    := GetNextAlias()
Local aArea  := GetArea()

cQuery := " SELECT * FROM "+RetSqlName("SZ5")+" SZ5 "
cQuery += " WHERE Z5_CARRO = '"+Alltrim(M->Z5_CARRO)+"' "
cQuery += " AND "+RetSqlCond("SZ5")+" "
cQuery += " Order By Z5_DATA DESC,Z5_KMFIM DESC "

TCQuery ChangeQuery(cQuery) New Alias Ali

While !Ali->(EOF()) .And. nKmFim == 0
	If Ali->Z5_DATA >= _dData                
		nKMFim := Ali->Z5_KMFIM
	Endif
	_dData := Ali->Z5_DATA
	Ali->(dbSkip())
Enddo
Ali->(dbCloseArea())
RestArea(aArea)

Return(nKMFim)
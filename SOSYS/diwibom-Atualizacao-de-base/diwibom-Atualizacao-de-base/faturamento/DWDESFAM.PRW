#INCLUDE "Protheus.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"

User Function DWDESFAM()


//_i := Len(aCols)

//_prod := ACOLS[_i][6]

IF type("DA1_CODPRO") = "U"
    _RET := ""
ELSE
    _RET := POSICIONE("SX5",1,XFILIAL("SX5")+"Z6"+POSICIONE("SB1",1,XFILIAL("SB1")+DA1_CODPRO, "B1_SUBGPO"),"X5_DESCRI")
ENDIF

//posicione("SX5",1,xFilial("SX5")+"Z6"+POSICIONE("SB1",1,XFILIAL("SB1")+_prod, "B1_SUBGPO"),"X5_DESCRI")

Return _RET

#INCLUDE "TBICONN.CH"
#INCLUDE "Protheus.Ch"
#INCLUDE "TOTVS.Ch"

user Function MT103NAT()

    PUBLIC cNatureza := Alltrim(PARAMIXB)
    //PRIVATE cNATz := Alltrim(PARAMIXB)

    M->D1_ZENNAT := cNatureza

Return .T.



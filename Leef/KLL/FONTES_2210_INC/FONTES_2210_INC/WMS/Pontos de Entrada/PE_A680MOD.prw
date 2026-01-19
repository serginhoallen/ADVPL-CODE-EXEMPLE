#include "PROTHEUS.CH"

/*/{Protheus.doc} A680MOD
Ponto de Entrada para Customizar mão de obra

@type function
@author César Mussi
@since 01/01/1901
@version P12.1.17

@return numerico
/*/

User Function A680MOD()

Local nModCal := Paramixb
Local _aArea  := GetArea()
Local nValRet := 0
Local _cProdMod:=APrModRec(SH1->H1_CODIGO)

//nValRet := SG2->G2_SETUP + (SH6->H6_QTDPROD * SG2->G2_TEMORI)
nValRet := (SH6->H6_QTDPROD * SG2->G2_TEMORI) //Correção Michelle 08/07/2020

RestArea(_aArea)
Return(nValRet)
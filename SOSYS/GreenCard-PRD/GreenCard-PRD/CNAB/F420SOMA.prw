#INCLUDE 'PROTHEUS.CH'

//------------------------------------------------------------------------------
/*/{Protheus.doc} F420SOMA
F420SOMA - Retorna saldo para título

O ponto de entrada F420SOMA tem como finalidade retornar o saldo para o titulo na 
geracao do arquivo CNAB.

@sample	Nenhum		
@return	Nenhum
@author	Alexandre Lelis
@since		01/10/2020
@version	12.0
/*/

USER FUNCTION F420SOMA() 

LOCAL nRet := 0

aArea := SE2->(GetArea())

_cSomaout := ""
_nSomaout := 0
_cSomaout := POSICIONE("FK7",2,SE2->E2_FILIAL+"SE2"+SE2->E2_FILIAL+"|"+SE2->E2_PREFIXO+"|"+SE2->E2_NUM+"|"+SE2->E2_PARCELA+"|"+SE2->E2_TIPO+"|"+SE2->E2_FORNECE+"|"+SE2->E2_LOJA,"FK7_IDDOC")
_nSomaout := POSICIONE("FKD",1,SE2->E2_FILIAL+"000001" + _cSomaout,"FKD_VALOR")

_cSomamult := ""
_nSomamult := 0
_cSomamult := POSICIONE("FK7",2,SE2->E2_FILIAL+"SE2"+SE2->E2_FILIAL+"|"+SE2->E2_PREFIXO+"|"+SE2->E2_NUM+"|"+SE2->E2_PARCELA+"|"+SE2->E2_TIPO+"|"+SE2->E2_FORNECE+"|"+SE2->E2_LOJA,"FK7_IDDOC")
_nSomamult := POSICIONE("FKD",1,SE2->E2_FILIAL+"000003" + _cSomamult,"FKD_VALOR")

_cSomajur  := ""
_nSomajur  := 0
_cSomajur  := POSICIONE("FK7",2,SE2->E2_FILIAL+"SE2"+SE2->E2_FILIAL+"|"+SE2->E2_PREFIXO+"|"+SE2->E2_NUM+"|"+SE2->E2_PARCELA+"|"+SE2->E2_TIPO+"|"+SE2->E2_FORNECE+"|"+SE2->E2_LOJA,"FK7_IDDOC")
_nSomajur  := POSICIONE("FKD",1,SE2->E2_FILIAL+"000002" + _cSomajur,"FKD_VALOR")

Restarea(aArea)



//nRet := SE2->E2_SALDO+SE2->E2_SDACRES-SE2->E2_SDDECRE+SE2->E2_XVALOUT+SE2->E2_VALJUR
nRet := SE2->E2_SALDO+SE2->E2_ACRESC-SE2->E2_DECRESC+_nSomamult+_nSomajur+_nSomaout

RETURN nRet

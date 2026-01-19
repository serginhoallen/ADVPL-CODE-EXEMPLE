#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} ACD023VQ
Faz a validação da quantidade apontada pelo usuario ... Corrige a validação padrao
no campo CBH_QTD apenas para apontamento via TELNET

@type function
@author Rafael Scheibler
@since 02/03/2020
@version P12.1.25

@return lRet
/*/

user function ACD023VQ()

Local _cOP          := PARAMIXB[1]
Local _cOperacao    := PARAMIXB[2]
Local _cOperador    := PARAMIXB[3]
Local _nQTD         := PARAMIXB[4]
Local _lInicio      := PARAMIXB[5]

Local lRet := .t.

If IsTelnet() .and. VtModelo() == "RF"
    lRet := U_CB023Qtd(_cOP,_cOperacao,_cOperador,_nQTD,_lInicio)
Endif

Return lRet
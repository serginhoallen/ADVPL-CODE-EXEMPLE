#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MTA241DOC
Ponto de Entrada bloquear o campo Documento para a Movimentação
Interna.
Definido como .F. (Não permite alterar)

@type function
@author Rafael Scheibler
@since 05/02/2019
@version P12.1.17

/*/

//BLOQUEIA O CAMPO DOCUMENTO
User Function MTA241DOC()

Local _lRet := .f.

IF IsInCallStack("WTRFCQ73")
   //Valida a possibilidade do numero do documento ser informado quando a rotina vier deste PE
   // que é chamado na WMSV073
    _lRet := .t.
ENDIF

Return(_lRet)

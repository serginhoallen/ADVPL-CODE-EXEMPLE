#include "Totvs.ch"
#include "Protheus.ch"

/*/
========================================================================================
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦|¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦||||||¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦|||||¦¦¦¦
¦¦+------------+---------------------------------------------------------------------+¦¦
¦¦¦ Programa   ¦ CNTA300                                         ¦ Versão ¦    01    ¦¦¦
¦¦+------------+---------------------------------------------------------------------+¦¦
¦¦¦ Autor      ¦ Cassiano Mendes - Econsiste                     ¦ Data   ¦ 22/07/20 ¦¦¦
¦¦+------------+---------------------------------------------------------------------+¦¦
¦¦¦ Descriçào  ¦ Ponto de entrada em MVC                                             ¦¦¦
¦¦+------------+---------------------------------------------------------------------+¦¦
¦¦¦ Uso        ¦ Gestão de Contratos - Inclusão e revisão dos contratos              ¦¦¦
¦¦+------------+---------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦||||||¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦|||||¦
========================================================================================
/*/

User Function CNTA300()

Local aParam     := PARAMIXB
Local xRet       := .T.
Local oObj       := ''
Local cIdPonto   := ''
Local cIdModel   := ''
Local lIsGrid    := .F.

Local aAlias    := GetArea()

    If aParam <> NIL
        
        oObj       := aParam[1]
        cIdPonto   := aParam[2]
        cIdModel   := aParam[3]
        lIsGrid    := ( Len( aParam ) > 3 )
        
        If cIdPonto == 'MODELCOMMITNTTS'
                
                If INCLUI
                    IF VAZIO(CN9->CN9_REVISA)
                        U_ECWFGCT01(1) // Inclusão de Contrato
                    Else
                        U_ECWFGCT01(2) // Revisão de Contrato
                    EndIf
                EndIf                                         
        EndIf

    EndIf

    RestArea(aAlias)

Return xRet

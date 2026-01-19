#include 'protheus.ch'
#include 'parmtype.ch'

User Function ValCaixa()

    Local cValor   := ''

    cValor := STRZERO((ROUND((SE1->E1_VALOR - (SE1->E1_IRRF + SE1->E1_INSS + SE1->E1_COFINS + SE1->E1_PIS + SE1->E1_CSLL)),2)*100),13) 

Return (cValor)

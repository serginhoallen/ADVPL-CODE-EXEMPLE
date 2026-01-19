#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MT097GRV
Função Responsável pela gravação da tabela SCR contendo o controle de bloqueio e liberação dos documentos com alçada. 
ExpL2 = .T. continua o processo da MaAlcDoc e grava a tabela SCR.
ExpL2 = .F. Interrompe o processo e não grava a tabela SCR.

Se o PE_MTA120G1 gerar .T., GRAVA SCR ... 

@type function
@author Rafael Scheibler
@since 20/05/2020
@version P12.1.25

@return null
/*/

User Function MT097GRV

Local lRet:= .t.  
Local aAreaSC7 := SC7->(GetArea())

//Verificação das variáveis criadas em MTA120G1
if Type("lGeraSCR") == "L"
    lRet := lGeraSCR
endif

RestArea(aAreaSC7)

Return(lRet)

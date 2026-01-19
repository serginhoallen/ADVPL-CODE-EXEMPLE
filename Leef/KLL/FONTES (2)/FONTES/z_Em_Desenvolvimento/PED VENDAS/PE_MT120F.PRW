#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MT120F
Altera campo C7_CONAPRO conforme "desvio" de determinados campos
- PE_MTA120G1
- PE_MT097GRV

@type function
@author Rafael Scheibler
@since 20/05/2020
@version P12.1.25

@return null
/*/
User Function MT120F()

Local i
    
if Type("lGeraSCR") == "L"

    if !lGeraSCR //Não Altera Bloqueio da SCR

        For i:=1 to len(aLibera)

            DBSelectArea("SC7")
            DBGOTO(aLibera[i,1])
            
            if SC7->C7_CONAPRO <> aLibera[i,2]
                RecLock("SC7", .f.)
                    SC7->C7_CONAPRO := aLibera[i,2]
                MsUnlock()
            endif

        Next i

    endif
endif

Return

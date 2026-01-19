#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MT110TEL
MOTIVO: Bloqueio dos campos cabeçalho da Solicitação de Compras

@type function
@author Rafael Scheibler
@since 25/08/2020
@version P12.1.25

@return null
/*/

User Function MT110TEL()

Local _oDLG := PARAMIXB[1]
Local _nOPc := PARAMIXB[3]

Local i

if _nOPc == 3 .or. _nOPc == 4 //INCLUI

    For i:=1 to len(_oDLG:AControls)
        IF "CA110NUM" $ UPPER(_oDLG:AControls[i]:CREADVAR)
            
            //Aqui fará aleteração da propriedade do campo CA105NUM
            _oDLG:AControls[i]:BWHEN := { ||.F. }

        ENDIF

        IF "CSOLIC" $ UPPER(_oDLG:AControls[i]:CREADVAR)
            
            //Aqui fará aleteração da propriedade do campo CA105NUM
            _oDLG:AControls[i]:BWHEN := { ||.F. }

        ENDIF

        IF "DA110DATA" $ UPPER(_oDLG:AControls[i]:CREADVAR)
            
            //Aqui fará aleteração da propriedade do campo CA105NUM
            _oDLG:AControls[i]:BWHEN := { ||.F. }

        ENDIF


    Next i
ENDIF
*/

Return

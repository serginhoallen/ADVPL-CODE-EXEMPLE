#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MT105SCR
MOTIVO: Bloqueio dos campos cabeçalho da Solicitação ao Armazém

@type function
@author Rafael Scheibler
@since 25/08/2020
@version P12.1.25

@return null
/*/

User Function MT105SCR()

Local _oDLG := ParamIxb[1]
Local _nOpc := ParamIxb[2]

Local i

if _nOPc == 3 .or. _nOPc == 4 //INCLUI

    For i:=1 to len(_oDLG:AControls)
        IF "CA105NUM" $ UPPER(_oDLG:AControls[i]:CREADVAR)
            
            //Aqui fará aleteração da propriedade do campo CA105NUM
            _oDLG:AControls[i]:BWHEN := { ||.F. }

        ENDIF

        IF "CSOLIC" $ UPPER(_oDLG:AControls[i]:CREADVAR)
            
            //Aqui fará aleteração da propriedade do campo CA105NUM
            _oDLG:AControls[i]:BWHEN := { ||.F. }

        ENDIF

        IF "DA105DATA" $ UPPER(_oDLG:AControls[i]:CREADVAR)
            
            //Aqui fará aleteração da propriedade do campo CA105NUM
            _oDLG:AControls[i]:BWHEN := { ||.F. }

        ENDIF


    Next i
ENDIF

Return

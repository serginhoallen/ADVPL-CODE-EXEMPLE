#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} VL500WMSA
Validação criada para o MV_PAR01 e MV_PAR02 para impedir que
várias OPs sejam requisitadas ao mesmo tempo.
Isso garante um nro único de documento para as convocações
Cada OP terá um DOC para convocação

@type function
@author Rafael Scheibler
@since 30/05/2019
@version P12.1.17

@return lRet (lógico)
/*/

user function VL500WMSA()

Local _lRet		:= .f.

    IF "MV_PAR01" $ __READVAR
        IF EMPTY(MV_PAR01)
		Alert("Uma OP deve ser informada ... ")
        ELSE
		MV_PAR02 := MV_PAR01 //Garanto que a mesma OP está nas 2 perguntas ...
		_lRet := .t.
        ENDIF
    ENDIF

    IF "MV_PAR02" $ __READVAR
        IF EMPTY(MV_PAR02)
		Alert("Uma OP deve ser informada ... ")
        ELSE
            IF MV_PAR02 <> MV_PAR01
			Alert("Somente a mesma OP pode ser informada ... ")
            ELSE
			_lRet := .t.
            ENDIF
        ENDIF

    ENDIF
	
return _lRet
#include "rwmake.ch"

user function lanc001()

_CAREA:=GETAREA()

_xCC:=SRZ->RZ_CC
_xMat:=SRZ->RZ_MAT

DbSelectArea("SRA")
DbSetOrder(1)
DbSeek(xFilial("SRA")+_xMat,.f.)

_xCatfunc:=SRA->RA_CATFUNC

/*   anterior
IF ALLTRIM(SUBSTR(_xCC,1,2)) == "12"
   _xConta:="422020002"
ELSEIF ALLTRIM(SUBSTR(_xCC,1,2)) == "11" .AND. _xCatfunc =="P"
   _xConta:="421010002"
ELSEIF ALLTRIM(SUBSTR(_xCC,1,2)) == "11" .AND. _xCatfunc <> "P"
   _xConta:="421020002"
ENDIF
*/
 
	IF ALLTRIM(SUBSTR(SRZ->RZ_CC,1,2)) == "12"
		_Debito:="422020002"
	ELSEIF ALLTRIM(SRZ->RZ_CC) == "11101" //PRO LABORE
		_Debito:="421010002"
	ELSEIF ALLTRIM(SUBSTR(SRZ->RZ_CC,1,2)) == "11" .AND. ALLTRIM(SRZ->RZ_CC) <> "11101"
		_Debito:="421020002"
	ENDIF



RESTAREA(_CAREA)

RETURN(_xConta)
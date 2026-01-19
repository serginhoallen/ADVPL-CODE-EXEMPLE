#include 'protheus.ch'
#include 'parmtype.ch'


/*/{Protheus.doc} DLV080VL
Faz a validação para o novo endereço digitado pelo operador na convocação 
DLENDERECA()

@type function
@author Rafael Scheibler
@since 21/05/2019
@version P12.1.17

@return null
/*/

user function DLV080VL()

Local lRetPE 	:= .f.
Local _cLocal	:= SDB->DB_LOCAL
Local _cEndereco:= paramixb[1]

DbSelectARea("SBE")
DBSetOrder(1)
    if Dbseek(xFilial("SBE")+_cLocal+_cEndereco) //BE_FILIAL+BE_LOCAL+BE_LOCALIZ+BE_ESTFIS
	lRetPE := .t.
    endif
	
return lRetPE
#INCLUDE "protheus.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE "PARMTYPE.CH"

/*/{Protheus.doc} MDIOK
Permite ou não o uso do SIGAMDI - Se user estiver no grupo 000028 - Entra

@type function
@author Rafael Scheibler
@since 11/03/2020 
@version P12.1.25

@return logico
/*/

User Function MDIOK

Local lRet    := .F.
Local cNomUsr := UsrRetName( RetCodUsr() )
Local i

aCodGrupos := UsrRetGrp(cNomUsr)

if RetCodUsr() == "000000"
    Return .t.
else
    
    For i:=1 to len(aCodGrupos)
        if aCodGrupos[i] == "000028"
            lRet := .t.
        endif
    Next i

EndIf

IF !lRet
    MSGAlert("Você não tem permissão para Múltiplos acessos. Acesse o sistema usando SIGAADV!","A T E N Ç Ã O")
ENDIF

Return lRet

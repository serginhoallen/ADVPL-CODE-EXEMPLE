#include "rwmake.ch"

/*/{Protheus.doc} AF010TOK
Validacao de dados SN1 
O ponto de entrada AF010TOK valida os dados digitados antes da gravação.

@type function
@author Rafael Scheibler
@since 29/06/2021

@param 

@return LOGICO
/*/

User function AF010TOK()

Local aArea     := GetArea()
Local cMensagem := ""
Local cBase     := alltrim(M->N1_CBASE)
Local cItem     := alltrim(M->N1_ITEM)
Local lRet      := .t.

If lRet .and. LEN(cBase) < 10
    cMensagem := "Código do Bem deve conter 10 caracteres. Verifique!"
    Help("ATFA010",1,"HELP","VALCHAPA",cMensagem,1,0)
    lRet := .F.
Endif

if lRet .and. LEN(cItem) < 4
    cMensagem := "O Item deve conter 4 caracteres. Verifique!"
    Help("ATFA010",1,"HELP","VALCHAPA",cMensagem,1,0)
    lRet := .F.
endif

RestArea(aArea)
SN1->(DbSetOrder(1))

Return lRet

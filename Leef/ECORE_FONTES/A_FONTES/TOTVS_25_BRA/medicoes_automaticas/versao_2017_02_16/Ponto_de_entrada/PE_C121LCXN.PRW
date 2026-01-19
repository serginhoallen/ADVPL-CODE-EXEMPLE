#include "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TBICONN.CH"
 
/*/{Protheus.doc} C121LCXN
    Possibilita carregar dados adicionais à CXN(Planilhas da Medição) durante sua carga
@since 04/10/2022
@param oModelCXN    , objeto    , instância de FwFormGrid do submodelo CXN
@param cAliasQry    , caractere , alias com o resultado da query
@return Nil
/*/User Function C121LCXN()
    Local oModelCXN := PARAMIXB[1]
    Local cAliasQry := PARAMIXB[2]
     //Nesse exemplo se pressupõe que usuário criou campos customizados no dicionário(SX3), porém seria possível adicionar campos virtuais utilizando os p.e C121MCPO e C121VCPO
    if oModelCXN:HasField("CXN_CLIENT") .And. (cAliasQry)->(FieldPos("CNA_CLIENT") > 0)       
        oModelCXN:LoadValue("CXN_CLIENT", (cAliasQry)->CNA_CLIENT)
    endif
    if oModelCXN:HasField("CXN_LJCLI") .And. (cAliasQry)->(FieldPos("CNA_LOJACL") > 0)       
        oModelCXN:LoadValue("CXN_LJCLI", (cAliasQry)->CNA_LOJACL)
    endif
Return Nil

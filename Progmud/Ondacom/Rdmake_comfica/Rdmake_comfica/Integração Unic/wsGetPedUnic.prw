#include "protheus.ch"
#include "totvs.ch"
#include "restful.ch"
#include "fileio.ch"
#include "tbiconn.ch"
#include "tbicode.ch"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"
#include "rwmake.ch"

/*/{Protheus.doc} WSCOMFAT
// WS REST Documentos 
@author Henrique Martins
@since 25/07/2024
@version 1.0
@type function
/*/

WSRESTFUL WSUNICSC DESCRIPTION "Pedido de Compras Protheus x Unic"


	WSDATA empresa  	    AS STRING
	WSDATA filial           AS STRING
	WSDATA Numde            AS STRING OPTIONAL
	WSDATA Numate           AS STRING OPTIONAL
	WSDATA CGC              AS STRING OPTIONAL
	WSDATA dataDisp         AS STRING OPTIONAL
	WSDATA dataDispAte      AS STRING OPTIONAL
	WSDATA token	        AS STRING


	WSMETHOD GET PedidosUnic DESCRIPTION "Lista Pedido de compras Protheus x Unic"  WSSYNTAX "PedidosUnic" PATH "PedidosUnic/"


END WSRESTFUL

WSMETHOD GET PedidosUnic WSRECEIVE token, empresa, filial, Numde, Numate,;
	CGC, dataDisp, dataDispAte WSSERVICE WSUNICSC
Local lRet      := .T.
Local lOpenEnv  := .F.
Local jData     := JsonObject():New()
Local jTmp      := JsonObject():New()
Local cAlias
Local cWhere    := ""

//If !FWFilExist(self:empresa, self:filial)
//	SetRestFault(400, "Empresa/Filial nao encontrada")
//	return .F.
//Endif

// Garantindo o ambiente aberto
RPCCLEARENV()
RpcSetType(3)
If !RpcSetEnv(self:empresa, self:filial)
	jData["error"]   := "Nao foi possivel conectar no servidor, tente novamente mais tarde."
	jData["code"]     := "500"

	SetRestFault(500, "Nao foi possivel conectar no servidor, tente novamente mais tarde.")
return .F.
Endif

lOpenEnv := .T.

cWhere := "% SC7.D_E_L_E_T_ <> '*' "

If !Empty(self:Numde)
	cWhere += " AND C7_XSCUNIC BETWEEN '"+ AllTrim(self:Numde)  + "' AND '"+ AllTrim(self:Numate) +"'  "
Endif

If !Empty(self:CGC)
	cWhere += " AND A2_CGC = '"+ AllTrim(self:CGC) +"' "
Endif

If !Empty(self:dataDisp)
	cWhere += " AND C7_XDTINTU BETWEEN '"+ DTOS(CTOD(self:dataDisp)) +"' AND '"+ DTOS(CTOD(self:dataDispAte)) +"' "
EndIf

cWhere += "AND C7_XSCUNIC <> '' %"

cAlias  := GetNextAlias()
jData["Pedidos"] := {}

BeginSql alias cAlias

    SELECT DISTINCT TOP 200 C7_FILIAL, C7_FORNECE, C7_LOJA, C7_NUM, C7_XSCUNIC, A2_CGC
    FROM SC7010 SC7 
    LEFT JOIN SA2010 SA2 ON A2_COD = C7_FORNECE AND A2_LOJA = C7_LOJA AND SA2.D_E_L_E_T_ <> '*'
    WHERE  %exp:cWhere%
    ORDER BY SC7.C7_NUM DESC

EndSql

While !(cAlias)->(Eof())

	jTmp := JsonObject():New()
	//jTmp["cabecalho"]   := JsonObject():New()

	jTmp["filial"]           := ALLTRIM((cAlias)->C7_FILIAL)
	jTmp["fornecedor"]       := ALLTRIM((cAlias)->C7_FORNECE)
	jTmp["loja"]             := ALLTRIM((cAlias)->C7_LOJA)
	jTmp["cnpj"]             := ALLTRIM((cAlias)->A2_CGC)
	jTmp["pedido"]           := ALLTRIM((cAlias)->C7_NUM)
	jTmp["solicitacao_unic"] := ALLTRIM((cAlias)->C7_XSCUNIC)

	aAdd(jData["Pedidos"], JTmp)

	(cAlias)->(DbSkip())

End

If lRet
	Self:SetContentType("application/json")
	SeLf:SetResponse(jData:toJson())
Endif

If Select(cAlias) > 0
	(cAlias)->(DbCloseArea())
Endif

If lOpenEnv
	RPCCLEARENV()
Endif

Return lRet

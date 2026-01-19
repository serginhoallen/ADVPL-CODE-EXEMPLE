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

WSRESTFUL WSPOAPR DESCRIPTION "Pedido de Compras em aprovacao"


	WSDATA empresa  	    AS STRING
	WSDATA filial           AS STRING
	WSDATA Numde            AS STRING OPTIONAL
	WSDATA Numate           AS STRING OPTIONAL
	WSDATA PageNumber       AS NUMBER OPTIONAL
	WSDATA RowsPage         AS NUMBER OPTIONAL
	WSDATA datade           AS STRING OPTIONAL
	WSDATA dataate          AS STRING OPTIONAL


	WSDATA token	        AS STRING


	WSMETHOD GET PushaseOrderApr DESCRIPTION "Lista Pedido de compras em aprovacao"  WSSYNTAX "PushaseOrderApr" PATH "PushaseOrderApr/"


END WSRESTFUL

WSMETHOD GET PushaseOrderApr WSRECEIVE token, empresa, filial, PageNumber, RowsPage, Numde, Numate,;
	datade, dataate WSSERVICE WSPOAPR
Local lRet      := .T.
Local lOpenEnv  := .F.
Local jData     := JsonObject():New()
Local jTmp      := JsonObject():New()
Local cAlias
Local cWhere    := ""

Local nTotPage	:= 0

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

If Val(self:RowsPage) > 50
	SetRestFault(400, "Quantidade de registros nao pode ser superior a 50")
return .F.
Endif

cWhere := "% CR_FILIAL = '"+xFilial("SCR")+"' "

If !Empty(self:Numde)
	cWhere += " AND CR_NUM BETWEEN '"+ AllTrim(self:Numde)  + "' AND '"+ AllTrim(self:Numate) +"'  "
Endif

If !Empty(self:datade)
	cWhere += " AND CR_EMISSAO BETWEEN '"+ AllTrim(self:datade)  + "' AND '"+ AllTrim(self:dataate) +"' "
Endif

cWhere += " AND SCR.D_E_L_E_T_ <> '*' AND CR_STATUS IN ('01','02') %"

cAlias  := GetNextAlias()
jData["documentos"] := {}

BeginSql alias cAlias

    column CR_EMISSAO as date 

    SELECT DISTINCT CR_FILIAL, CR_NUM, C7_FORNECE, C7_LOJA, A2_NOME, CR_TIPO, CR_USER, AK_NOME, CR_APROV, CR_GRUPO, CR_NIVEL, CR_STATUS, CR_EMISSAO, CR_TOTAL,
    CEILING(COUNT(*) OVER()/%exp:Val(self:RowsPage)%) AS TotalPages
    FROM SCR020 SCR
    LEFT JOIN  SC7020 SC7 ON C7_FILIAL = CR_FILIAL AND C7_NUM = CR_NUM AND SC7.D_E_L_E_T_ <> '*'
    LEFT JOIN  SA2020 SA2 ON A2_FILIAL = %xFilial:SA2% AND A2_COD = C7_FORNECE AND A2_LOJA = C7_LOJA AND SA2.D_E_L_E_T_ <> '*'
    LEFT JOIN  SAK020 SAK ON AK_FILIAL = CR_FILIAL AND AK_USER = CR_USER AND  SAK.D_E_L_E_T_ <> '*'
    WHERE %exp:cWhere%
    ORDER BY CR_FILIAL, CR_NUM
    OFFSET (%exp:Val(self:PageNumber)% - 1) * %exp:Val(self:RowsPage)% ROWS
	FETCH NEXT %exp:Val(self:RowsPage)% ROWS ONLY

EndSql

While !(cAlias)->(Eof())

	If (nTotPage) == 0
		nTotPage := (cAlias)->TotalPages
	Endif

	jTmp := JsonObject():New()
	//jTmp["cabecalho"]   := JsonObject():New()

	jTmp["filial"]            := ALLTRIM((cAlias)->CR_FILIAL)
	jTmp["pedido"]            := ALLTRIM((cAlias)->CR_NUM)
	jTmp["tipo"]              := ALLTRIM((cAlias)->CR_TIPO)
	jTmp["fornecedor"]        := ALLTRIM((cAlias)->C7_FORNECE)
	jTmp["loja"]              := ALLTRIM((cAlias)->C7_LOJA)
	jTmp["nome_fornecedor"]   := ENCODEUTF8(ALLTRIM((cAlias)->A2_NOME))
	jTmp["aprovador"]         := ALLTRIM((cAlias)->CR_USER)
	jTmp["nome_aprovador"]    := ENCODEUTF8(ALLTRIM((cAlias)->AK_NOME))
	jTmp["grupo"]             := ALLTRIM((cAlias)->CR_GRUPO)
	jTmp["nivel"]             := ALLTRIM((cAlias)->CR_NIVEL)
	jTmp["status"]            := ALLTRIM((cAlias)->CR_STATUS)
	jTmp["emissao"]           := DTOC((cAlias)->CR_EMISSAO)
	jTmp["total"]             := (cAlias)->CR_TOTAL

	aAdd(jData["documentos"], JTmp)

	(cAlias)->(DbSkip())

End

jData["totalPages"] := nTotPage
jData["PageNumber"]	:= Val(self:PageNumber)
jData["RowsPage"]	:= Val(self:RowsPage)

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

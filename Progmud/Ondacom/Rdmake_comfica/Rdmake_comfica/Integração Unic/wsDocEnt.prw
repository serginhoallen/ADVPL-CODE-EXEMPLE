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
@author Fernanda S Silva
@since 22/04/2024
@version 1.0
@type function
/*/

WSRESTFUL WSDOCENT DESCRIPTION "Documento de Entrada"


	WSDATA empresa  	    AS STRING 
	WSDATA filial           AS STRING 
	WSDATA docde            AS STRING OPTIONAL
	WSDATA docate           AS STRING OPTIONAL
    WSDATA PageNumber       AS NUMBER OPTIONAL
    WSDATA RowsPage         AS NUMBER OPTIONAL
    WSDATA datade           AS STRING OPTIONAL
    WSDATA dataate          AS STRING OPTIONAL


	WSDATA token	        AS STRING


    WSMETHOD GET documentos DESCRIPTION "Lista Documentos de entrada"  WSSYNTAX "documentos" PATH "documentos/"


END WSRESTFUL    

WSMETHOD GET documentos WSRECEIVE token, empresa, filial, PageNumber, RowsPage, docde, docate,;
    datade, dataate WSSERVICE WSDOCENT
Local lRet      := .T.
Local lOpenEnv  := .F.
Local jData     := JsonObject():New()
Local jTmp      := JsonObject():New()
Local jItem     := JsonObject():New()
Local cAlias
Local cWhere    := ""
Local cDoc      := ""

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

cWhere := "% F1_FILIAL = '"+xFilial("SF1")+"' "

If !Empty(self:docDe)
    cWhere += " AND F1_DOC BETWEEN '"+ AllTrim(self:docde)  + "' AND '"+ AllTrim(self:docate) +"'  "
Endif

If !Empty(self:datade)
    cWhere += " AND F1_EMISSAO BETWEEN '"+ AllTrim(self:datade)  + "' AND '"+ AllTrim(self:dataate) +"' "
Endif

cWhere += " AND S.D_E_L_E_T_ = ' ' %"

cAlias  := GetNextAlias()
jData["documentos"] := {}

BeginSql alias cAlias

    column F1_EMISSAO as date 
    column F1_DTDIGIT as date

    SELECT F1_FILIAL, F1_DOC, F1_SERIE, F1_FORNECE, F1_LOJA, A2_NOME, F1_COND, E4_DESCRI, F1_TIPO, F1_EST, F1_EMISSAO, F1_DTDIGIT ,
    F1_CHVNFE,F1_VALBRUT,F1_VALMERC, D1_ITEM, D1_COD, D1_QUANT , D1_VUNIT ,D1_TOTAL ,D1_CF , D1_IPI , 
    D1_BASEIPI ,D1_PICM, D1_BASEICM, 
    CEILING(COUNT(*) OVER()/%exp:Val(self:RowsPage)%) AS TotalPages
    FROM SF1010 s 
    INNER JOIN SE4010 b ON b.E4_FILIAL = %xFilial:SE4% AND s.F1_COND = b.E4_CODIGO and b.D_E_L_E_T_ = ' '
    INNER JOIN SD1010 d ON s.F1_FILIAL = d.D1_FILIAL 
    and s.F1_DOC = d.D1_DOC and s.F1_SERIE = d.D1_SERIE and s.F1_FORNECE = d.D1_FORNECE 
    and s.F1_LOJA = d.D1_LOJA  
    and d.D_E_L_E_T_ =''
    INNER JOIN SA2010 SA2 on A2_FILIAL = %xFilial:SA2% AND A2_COD = F1_FORNECE 
    AND A2_LOJA = F1_LOJA AND SA2.D_E_L_E_T_= ' '
    WHERE %exp:cWhere%
    ORDER BY F1_FILIAL,F1_EMISSAO, F1_DOC, F1_SERIE,F1_FORNECE,F1_LOJA,D1_ITEM
	OFFSET (%exp:Val(self:PageNumber)% - 1) * %exp:Val(self:RowsPage)% ROWS
	FETCH NEXT %exp:Val(self:RowsPage)% ROWS ONLY

EndSql

While !(cAlias)->(Eof())

	If (nTotPage) == 0
		nTotPage := (cAlias)->TotalPages
	Endif

	jTmp := JsonObject():New()
    jTmp["cabecalho"]   := JsonObject():New()
    jTmp["itens"]       := {}
    jItem   := JsonObject():New()
    cDoc    := (cAlias)->F1_DOC 
    cSerie  := (cAlias)->F1_SERIE
    cForn   := (cAlias)->F1_FORNECE
    cLoja   := (cAlias)->F1_LOJA

    jTmp["cabecalho"]["filial"]             := ALLTRIM((cAlias)->F1_FILIAL)  
    jTmp["cabecalho"]["documento"]          := ALLTRIM((cAlias)->F1_DOC) 
    jTmp["cabecalho"]["serie"]              := ALLTRIM((cAlias)->F1_SERIE)
    jTmp["cabecalho"]["fornecedor"]         := ALLTRIM((cAlias)->F1_FORNECE)
    jTmp["cabecalho"]["loja"]               := ALLTRIM((cAlias)->F1_LOJA)
    jTmp["cabecalho"]["nome_fornecedor"]    := ENCODEUTF8(ALLTRIM((cAlias)->A2_NOME))
    jTmp["cabecalho"]["cond_pagamento"]     := ALLTRIM((cAlias)->F1_COND)
    jTmp["cabecalho"]["desc_cond_pag"]      := ENCODEUTF8(ALLTRIM((cAlias)->E4_DESCRI))
    jTmp["cabecalho"]["tipo"]               := ALLTRIM((cAlias)->F1_TIPO)
    jTmp["cabecalho"]["estado"]             := ALLTRIM((cAlias)->F1_EST)
    jTmp["cabecalho"]["emissao"]            := DTOC((cAlias)->F1_EMISSAO)
    jTmp["cabecalho"]["data_entrada"]       := DTOC((cAlias)->F1_DTDIGIT)
    jTmp["cabecalho"]["chave_nfe"]          := ALLTRIM((cAlias)->F1_CHVNFE)
    jTmp["cabecalho"]["valor_bruto"]        := (cAlias)->F1_VALBRUT
    jTmp["cabecalho"]["valor_mercadoria"]   := (cAlias)->F1_VALMERC

    //Item
    While !(cAlias)->(Eof()) .and. (cAlias)->F1_DOC == cDoc .and. ;
        cSerie == (cAlias)->F1_SERIE .and. cForn == (cAlias)->F1_FORNECE .and. ;
        cLoja == (cAlias)->F1_LOJA
        jItem                        := JsonObject():New()
        jItem["item"]                := ALLTRIM((cAlias)->D1_ITEM)
        jItem["codigo_produto"]      := ALLTRIM((cAlias)->D1_COD)
        jItem["quantidade"]          := (cAlias)->D1_QUANT
        jItem["preco_unitario"]      := (cAlias)->D1_VUNIT
        jItem["valor_total"]         := (cAlias)->D1_TOTAL
        jItem["cfop"]                := ALLTRIM((cAlias)->D1_CF)
        jItem["aliquota_ipi"]        := (cAlias)->D1_IPI 
        jItem["aliquota_icms"]       := (cAlias)->D1_PICM
        jItem["base_ipi"]            := (cAlias)->D1_BASEIPI
        jItem["base_icms"]           := (cAlias)->D1_BASEICM 
        AAdd(jTmp["itens"], jItem)
        (cAlias)->(DbSkip())
    End
    
    aAdd(jData["documentos"], JTmp)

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

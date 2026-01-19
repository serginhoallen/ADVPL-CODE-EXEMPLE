#include "protheus.ch"
#include "totvs.ch"
#include "restful.ch"
#include "fileio.ch"
#include "tbiconn.ch"
#include "tbicode.ch"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"

/*/{Protheus.doc} WSCOMFAT
// WS REST Produtos
@author Fernanda S Silva
@since 09/04/2024
@version 1.0
@type function
/*/

WSRESTFUL WSCOMFAT DESCRIPTION "Servicos de Faturamento"


	WSDATA empresa  	    AS STRING 
	WSDATA filial           AS STRING 
	WSDATA codigoproduto    AS STRING OPTIONAL
	WSDATA descproduto      AS STRING OPTIONAL
    WSDATA PageNumber       AS NUMBER OPTIONAL
    WSDATA RowsPage         AS NUMBER OPTIONAL
    WSDATA datade           AS STRING OPTIONAL
    WSDATA dataate          AS STRING OPTIONAL


	WSDATA token	        AS STRING


    WSMETHOD GET produtos DESCRIPTION "Lista produtos"  WSSYNTAX "produtos" PATH "produtos/"
    WSMETHOD PUT produtos DESCRIPTION "Atualiza produtos" PATH "/produtos/"
    WSMETHOD POST produtos DESCRIPTION "Insere produtos"  WSSYNTAX "produtos" PATH "produtos/"

END WSRESTFUL    

WSMETHOD GET produtos WSRECEIVE token, empresa, filial, PageNumber, RowsPage, codigoproduto, descproduto WSSERVICE WSCOMFAT
Local lRet      := .T.
Local lOpenEnv  := .F.
Local jData     := JsonObject():New()
Local jTmp      := JsonObject():New()
Local cAlias
Local cWhere    := ""
Local cCodProd  := If(ValType(self:codigoproduto)=="C", self:codigoproduto, '') 
Local cDscProd  := If(ValType(self:descproduto)=="C", self:descproduto, '')

Local nTotPage	:= 0

// Garantindo o ambiente aberto
RPCCLEARENV()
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

If !Empty(cCodProd) .or. !Empty(cDscProd) 
    cWhere := "% (B1_COD = '" + cCodProd + "'  OR B1_DESC LIKE '"+ AllTrim(cDscProd)  + "') AND D_E_L_E_T_ = ' ' AND B1_XUNICFL <> 'S' %"
Else
	cWhere := "% D_E_L_E_T_ = ' ' AND B1_XUNICFL <> 'S' %"
Endif

cAlias  := GetNextAlias()
jData["produtos"] := {}

BeginSql alias cAlias

	SELECT 
		B1_COD, B1_DESC,B1_TIPO,B1_UM,B1_LOCPAD,B1_CONTA,B1_POSIPI,B1_ORIGEM,B1_GARANT,B1_XUNICFL,B1_XUNICDT,
		CEILING(COUNT(*) OVER()/%exp:Val(self:RowsPage)%) AS TotalPages
	FROM %table:SB1%
	WHERE 
	%exp:cWhere%
	ORDER BY B1_COD
	OFFSET (%exp:Val(self:PageNumber)% - 1) * %exp:Val(self:RowsPage)% ROWS
	FETCH NEXT %exp:Val(self:RowsPage)% ROWS ONLY

EndSql

While !(cAlias)->(Eof())

	If (nTotPage) == 0
		nTotPage := (cAlias)->TotalPages
	Endif

	jTmp := JsonObject():New()

    jTmp["codigo"]          := ALLTRIM((cAlias)->B1_COD)
    jTmp["descricao"]       := (cAlias)->B1_DESC
    jTmp["tipo"]            := (cAlias)->B1_TIPO
    jTmp["unidade"]         := (cAlias)->B1_UM
    jTmp["armazem_pad"]     := (cAlias)->B1_LOCPAD
    jTmp["cta_contabil"]    := (cAlias)->B1_CONTA
    jTmp["pos_ipi_ncm"]     := (cAlias)->B1_POSIPI
    jTmp["origem"]          := (cAlias)->B1_ORIGEM
    jTmp["garantia"]        := (cAlias)->B1_GARANT  
    jTmp["flag_integrado"]  := (cAlias)->B1_XUNICFL
    jTmp["data_integracao"] := (cAlias)->B1_XUNICDT  


    aAdd(jData["produtos"], JTmp)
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

WSMETHOD POST produtos WSRECEIVE token, empresa, filial WSSERVICE WSCOMFAT
Local lRet      := .T.
Local cBody     := ::GetContent()
Local jBody     := JsonObject():New()
Local jData     := JsonObject():New()
Local xRet      := nil
Local aCampos   := {}
Local aVetor    := {}
Local aAux      := {}
Local aLogAuto  := {}
Local nLog      := 0
Local nX        := 0

Local cRet      := ""
Local cCampo	:= ""

Private lMsErroAuto     := .F.
Private lAutoErrNoFile	:= .T.

xRet :=  jBody:FromJson(cBody)
 
if !ValType(xRet) == "U"
    SetRestFault(400, "Json body mal formado")
    return .F.
endif

// Garantindo o ambiente aberto

If !RpcSetEnv(self:empresa, self:filial)
	jData["error"]   := "Nao foi possivel conectar no servidor, tente novamente mais tarde."
	jData["code"]     := "500"

	SetRestFault(500, "Nao foi possivel conectar no servidor, tente novamente mais tarde.")
	return .F.
Endif
lOpenEnv := .T.

If !jBody:HasProperty("campos")
    SetRestFault(400, "Propriedade Campos nao informada")
    return .F.
Endif

aCampos := jBody["campos"]:GetNames()

If Len(aCampos) <= 0
    SetRestFault(400, "Array de campos vazio")
    return .F.
Endif


For nX := 1 To Len(aCampos)
	cCampo := aCampos[nX]
    If !ValidaCampo(cCampo, jBody["campos"][cCampo])
        SetRestFault(400, "Campo '" + cCampo + "' enviado com tipo de valor errado.")
        return .F.
    Endif
Next nX


For nX := 1 To Len(aCampos)
    aAux := {aCampos[nx], Formata(aCampos[nx], jBody["campos"][aCampos[nx]]), Nil}
    AAdd(aVetor, aAux)
Next nX

aVetor := FWVetByDic( @aVetor )

MSExecAuto({|x,y| Mata010(x,y)},aVetor,3) 

If lMsErroAuto
    cRet := ""
    aLogAuto := GetAutoGRLog()
    For nLog := 1 To Len(aLogAuto)
        cRet += aLogAuto[nLog] + CRLF
    Next
    
    SetRestFault(400, cRet)
    Return .F.

Else

	jData["B1_COD"] 	:= SB1->B1_COD
	
	Self:SetContentType("application/json")
	Self:SetResponse(FwJsonSerialize(jData))
EndIf


Return lRet

WSMETHOD PUT produtos WSRECEIVE token, empresa, filial WSSERVICE WSCOMFAT
Local lRet      := .T.
Local cBody     := ::GetContent()
Local jBody     := JsonObject():New()
Local jData     := JsonObject():New()
Local xRet      := nil
Local aCampos   := {}
Local aVetor    := {}
Local aAux      := {}
Local aLogAuto  := {}
Local nLog      := 0
Local nX        := 0

Local cRet      := ""
Local cCampo	:= ""

Private lMsErroAuto     := .F.
Private lAutoErrNoFile	:= .T.

xRet :=  jBody:FromJson(cBody)
 
if !ValType(xRet) == "U"
    SetRestFault(400, "Json body mal formado")
    return .F.
endif

// Garantindo o ambiente aberto

RPCCLEARENV()

If !RpcSetEnv(self:empresa, self:filial)
	jData["error"]   := "Nao foi possivel conectar no servidor, tente novamente mais tarde."
	jData["code"]     := "500"

	SetRestFault(500, "Nao foi possivel conectar no servidor, tente novamente mais tarde.")
	return .F.
Endif
lOpenEnv := .T.

If !jBody:HasProperty("campos")
    SetRestFault(400, "Propriedade Campos nao informada")
    return .F.
Endif

aCampos := jBody["campos"]:GetNames()

If Len(aCampos) <= 0
    SetRestFault(400, "Array de campos vazio")
    return .F.
Endif

For nX := 1 To Len(aCampos)
	cCampo := aCampos[nX]
    If !ValidaCampo(cCampo, jBody["campos"][cCampo])
        SetRestFault(400, "Campo '" + cCampo + "' enviado com tipo de valor errado.")
        return .F.
    Endif
Next nX

For nX := 1 To Len(aCampos)
    aAux := {aCampos[nx], Formata(aCampos[nx], jBody["campos"][aCampos[nx]]), Nil}
    AAdd(aVetor, aAux)
Next nX

aVetor := FWVetByDic( @aVetor )

MSExecAuto({|x,y| Mata010(x,y)},aVetor,4)

If lMsErroAuto
    cRet := ""
    aLogAuto := GetAutoGRLog()
    For nLog := 1 To Len(aLogAuto)
        cRet += aLogAuto[nLog] + CRLF
    Next
    
    SetRestFault(400, cRet)
    Return .F.

Else

	jData["B1_COD"] 	:= jBody["campos"]["B1_COD"]

	Self:SetContentType("application/json")
	Self:SetResponse(FwJsonSerialize(jData))

EndIf

Return lRet

Static Function ValidaCampo(cCampo, xValor)
Local lRet := .T.
Local cTipo := FWSX3Util():GetFieldType(cCampo)

If cTipo == "N" 
    If  !ValType(xValor) == "N"
        lRet := .F.
    Endif
Elseif cTipo == "C" .or. cTipo == "M"
    If !ValType(xValor) == "C"
        lRet := .F.
    endif
Elseif cTipo == "D"
    If !ValType(xValor) == "C"
        lRet := .F.
    endif
elseif cTipo == "L"
    if ValType(xValor) == "L"
        lRet := .F.
    endif
Endif

Return lRet

Static Function Formata(cCampo, xValor)
Local xRet
Local cTipo := FWSX3Util():GetFieldType(cCampo)

If cTipo == "N" 
    If  ValType(xValor) == "N"
        xRet := xValor
    Elseif ValType(xValor) == "C"
        xRet := Val(xValor)
    else
        xRet := 0
    Endif
Elseif cTipo == "C" .or. cTipo == "M"
    If ValType(xValor) == "C"
        xRet := xValor
    else
        xRet := ""
    endif
Elseif cTipo == "D"
    If ValType(xValor) == "C"
        xRet := cTod(xValor)
    Else
        xRet  := CTOD("//")
    endif
elseif cTipo == "L"
    if ValType(xValor) == "L"
        xRet := xValor
    else
        xRet := .F.
    endif
Endif

Return xRet

#include 'totvs.ch'


/*/{Protheus.doc} A010TOK
PE no início das validações após a confirmação da inclusão ou alteração, antes da gravação do Produto.
Utilizado para gerar o código do produto baseado na regra da Stadtbus.
@type function
@author TOTVS RS - Bruno Silva
@since 05/04/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function A010TOK()
	Local ATRB := GetArea()
	Local cNewCod  := ""
	Local cGrupo   := Alltrim(M->B1_GRUPO)
	Local cFamilia := Alltrim(M->B1_ZCODFAM)
	Local nRecNo   := SB1->(RecNo())
	Local _cTitle := "Codificação de produtos por familia"
	local lRet := .T.
	If INCLUI
		cNewCod := U_ProdFam(cGrupo,cFamilia )
		//Alert(cNewCod)	
		If ! Empty(cNewCod)
			M->B1_COD := cNewCod
			MsgInfo("Produto cadastrado com o código: " + Alltrim(cNewCod) +".", _cTitle)		
		EndIf
		
		If Empty(cNewCod)
			MsgAlert("Ocorreu um problema na geracao do codigo do produto, ele sera gravado com o codigo "+ Alltrim(M->B1_COD)+".",_cTitle)
		EndIf
	EndIf
	RestArea(ATRB)
Return
//***************************************************************
User Function ProdFam(_cGrupo, _cFam)
	Local cCodigo := ""
	Local cQuery := ""              
	Local b1area:=getarea()
	// quando chamado da consulta padrao ZB0, em que a janela do F3 não é aberta (usuario digita o codigo direto no campo sem abrir F3)
	// a _cFam passado não fica posicionado no mesmo m->b1_zcodfam, então descarto os parametros e uso direto as variaveis.
	// Paulo Machado - Leef tecnologia - 27/04/18
	cCodigo:=m->b1_grupo+ALLTRIM(M->b1_zcodfam)
	cquery:="SELECT MAX(B1_COD) AS B1COD FROM "+RetSQLName("SB1") + " SB1 "
	cQuery += " WHERE SB1.D_E_L_E_T_ = '' " 
	cQuery += " AND B1_COD LIKE '"+ cCodigo +"%' "
	cQuery := ChangeQuery(cQuery)
    dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"XSB1",.T.,.T.)
    if Eof()
       cCodigo:=cCodigo+"001"
    else   
       cCodigo:=SOMA1(ALLTRIM(XSB1->B1COD))
    endif    
    dbselectarea("XSB1")
    dbclosearea("XSB1")
    restarea(b1area)
Return cCodigo
//***************************************************************
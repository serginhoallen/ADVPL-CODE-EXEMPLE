#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออออปฑฑ
ฑฑบPrograma  ณML_FS1    บ Autor ณ Jose Vergani       บ Data ณ  30/01/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออออนฑฑ
ฑฑบDescricao ณ Cria as conservadoras no cadastro de produtos para o inicio บฑฑ
ฑฑบ          ณ da implantacao do field service                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Exclusivo para Empresa Diwibom                              บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function ML_FS1()

Local cCadastro := "Criacao de Produtos - Field Service (FASE 1)"
Local aSays     := {}
Local aButtons  := {}
Local nOpca     := 0
Local lPerg     := .F.

AADD(aSays,"   Este programa tem como objetivo criar registros no cadastro de    ")
AADD(aSays,"   produtos baseado no cadastro de bens. Este programa serแ utili-   ")
AADD(aSays,"   zado somente uma vez para este fim. FASE 1 - MODULO FIELD SERVICE ")

AADD(aButtons, { 1,.T.,{|| nOpca :=  1, If( nOpca == 1, FechaBatch(), Nil ) }})
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
	Processa( { |lEnd| Continua() } )
Endif

Return

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ    Funcao de Processamento     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Static Function Continua()

Local _aArea    := GetArea()
Local _aArea2
Local _sQuery   := ""
Local cTmpAlias := ""
Local cTmpAlia2 := ""
Private cString := ""

_aArea    := GetArea()
cTmpALias := GetNextAlias()
_sQuery   := ""
_sQuery   += " SELECT ST9.T9_CODBEM, "
_sQuery   += "        ST9.T9_NOME, "
_sQuery   += "        ST9.T9_CLIENTE, "
_sQuery   += "        ST9.T9_LOJACLI, "
_sQuery   += "        ST9.T9_FABRICA, "
_sQuery   += "        ST9.T9_NOTA, "
_sQuery   += "        ST9.T9_DTINSTA, "
_sQuery   += "        ST7.T7_NOME "
_sQuery   += "   FROM "+RetSqlName("ST9")+" ST9, "
_sQuery   += "        "+RetSqlName("ST7")+" ST7 "
_sQuery   += "  WHERE ST7.T7_FABRICA = ST9.T9_FABRICA "
_sQuery   += "    AND ST9.T9_STSKIBN <> '06' "
_sQuery   += "    AND ST9.T9_GRUPO   = '01' "  //SO CONSERVADORAS - POR ENQUANTO
_sQuery   += "    AND ST7.T7_FILIAL  = '"+xFilial("ST7")+"' "
_sQuery   += "    AND ST9.T9_FILIAL  = '"+xFilial("ST9")+"' "
_sQuery   += "    AND ST7.D_E_L_E_T_ = '' "
_sQuery   += "    AND ST9.D_E_L_E_T_ = '' "
_sQuery   += " ORDER BY ST9.T9_CODBEM "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
TCSetField(cTmpAlias,"T9_DTINSTA","D")
Do While !(cTmpAlias)->(EOF())
	
	IncProc("Processando conservadora... " + (cTmpAlias)->T9_CODBEM )
	
	DbSelectArea("SB1")
	DbSetOrder(1)
	If !(DbSeek(xFilial("SB1")+"100"+(cTmpAlias)->T9_CODBEM))
		RecLock("SB1",.T.)
		SB1->B1_FILIAL  := xFilial("SB1")                          //FILIAL
		SB1->B1_COD     := ("100"+ALLTRIM((cTmpAlias)->T9_CODBEM)) //CODIGO
		SB1->B1_DESC    := ALLTRIM((cTmpAlias)->T9_NOME)           //DESCRICAO
		SB1->B1_GRUPO   := "0010"                                  //GRUPO
		SB1->B1_UM      := "UN"                                 	  //UNIDADE DE MEDIDA
		SB1->B1_TIPO    := "MC"                                 	  //TIPO
		SB1->B1_LOCPAD  := "05"                                 	  //ALMOXARIFADO
		SB1->B1_CODBAR  := "000000000000000"                    	  //CODIGO DE BARRAS
		SB1->B1_ENVDMIS := "N"                                  	  //ENVIA DMIS
		SB1->B1_MSBLQL  := "2"                                  	  //BLOQUEADO
		SB1->B1_TS      := "503"                                   //TIPO DE SAIDA PADRAO
		SB1->B1_TE      := "010"                                   //TIPO DE ENTRADA PADRAO
		SB1->B1_FABRIC  := ALLTRIM((cTmpAlias)->T7_NOME)           //FABRICANTE
		MsUnlock("SB1")
	EndIf
	
	//ATUALIZA A DATA DE INSTALACAO NO CADASTRO DE CONSERVADORAS
	If Empty((cTmpAlias)->T9_DTINSTA)
		
		DbSelectArea("ST9")
		DbSetOrder(1)
		If (DbSeek(xFilial("ST9")+(cTmpAlias)->T9_CODBEM))
			RecLock("ST9",.F.)
			//F2_FILIAL+F2_CLIENTE+F2_LOJA+F2_DOC+F2_SERIE
			ST9->T9_DTINSTA := fBuscaCpo("SF2",;
			2,;
			xFilial("SF2")+(cTmpAlias)->T9_CLIENTE+;
			(cTmpAlias)->T9_LOJACLI+(cTmpAlias)->T9_NOTA+"1   ",;
			"F2_EMISSAO") //DATA DA INSTALACAO
			ST9->T9_CODESTO := ("100"+ALLTRIM((cTmpAlias)->T9_CODBEM)) //CODIGO DO PRODUTO
		EndIf
		
	EndIf
	
	(cTmpAlias)->(DbSkip())
	
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

Return
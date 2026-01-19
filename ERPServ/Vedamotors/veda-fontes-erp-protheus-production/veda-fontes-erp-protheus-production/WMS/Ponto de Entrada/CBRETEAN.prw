#include "protheus.ch"

/*/{Protheus.doc} CBRETEAN
(Ponto de Entrada utilizado para informar os dados pertinentes a etiquetas,
 quando utilizadas etiquetas de código natural, dessa forma ele permite
 a criação da própria composição da quantidade por embalagem e interpretação de
 leitura do código de barras.)
@type user function
@author Fabricio Cargnin
@since 05/15/14
@version 1.0.3
@param PARAMIXB[01] - Código da etiqueta lida.
@return aRet ? Vetor {"Código do Produto","Quantidade(Embalagem normalmente analisado na nQE := SB1->B1_QE no processo padrão)","Lote","Data de Validade","Número de Série","Endereço Destino"}
@see (https://tdn.totvs.com/pages/releaseview.action?pageId=6091038)
/*/

/*
Retorno devera ser um array conforme abaixo:

{codigo do produto,quantidade,lote,data de validade, numero de serie}

Quando retorna quantidade igual a zero pede para o usuário digitar a quantidade coletada

B1_EAN + DÍGITO => SB5

*/

User function CBRETEAN()
	Local cCod:=ParamIXB[1]
	Local aRet:={"",0,"",CTOD(""),""}
	Local lAchou:=.F.
	Local nQuant:=0
	Local aRetorno:={}
	Local cProduto:=""
	Local cFuncao:=""

	cFuncao:=FunName()

	SB1->(DBSetOrder(1)) //CODIGO DE BARRAS UNITARIO
	lAchou:=SB1->(DBSeek(xFilial("SB1") + cCod))

	If !lAchou
		SB1->(dbOrderNickName("SB1VD02"))
		lAchou:=SB1->(DBSeek(xFilial("SB1") + cCod))

		If !lAchou

			If len(Alltrim(cCod))==14  /// Busca código EAN14---

				lAchou:=SB1->(DBSeek(xFilial("SB1") + Subs(cCod,1,13)))

				If lAchou
					aRetorno:=U_RQdEAN14(SB1->B1_COD,cCod,1)
					lAchou:=aRetorno[1]
					nQuant:=aRetorno[2]
					cProduto:=SB1->B1_COD
				Endif
			Endif
		Else
			cProduto:=SB1->B1_COD
			If(cFuncao!="WMSV001" .and. cFuncao!="WMSA320" .and. cFuncao!="WMSV095" .and. cFuncao!="WMSV090")
				nQuant:=SB1->B1_QE
			EndIf
		Endif
	Else
		cProduto:=SB1->B1_COD
		If(cFuncao!="WMSV001" .and. cFuncao!="WMSA320" .and. cFuncao!="WMSV095" .and. cFuncao!="WMSV090")
			nQuant:=SB1->B1_QE
		EndIf
	Endif

	If lAchou
		SB1->(DBSetOrder(1)) //CODIGO DE BARRAS UNITARIO
		SB1->(DBSeek(xFilial("SB1")+cProduto))
		aRet:={SB1->B1_COD,nQuant,PadR("", TamSX3("CB8_LOTECT")[1]),date()/*CTOD("")*/,PadR("", TamSX3("BF_NUMSERI")[1]),PadR("", TamSX3("BE_LOCALIZ")[1])}
		/*
		conout("CBRETEAN")
		conout("Produto: "+AllTrim(cValToChar(aRet[1])))
		conout("Qtde: "+AllTrim(cValToChar(aRet[2])))
		conout("Lote: "+AllTrim(cValToChar(aRet[3])))
		conout("Data: "+AllTrim(cValToChar(aRet[4])))
		conout("Num Serie: "+AllTrim(cValToChar(aRet[5])))
		conout("Endereco: "+AllTrim(cValToChar(aRet[6])))
		*/

	Endif

Return aRet

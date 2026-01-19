#Include 'Protheus.ch'

/*
* Funcao				: TMKCBPRO
* Autor				: DANIEL TORNISIELO - EXXEMPLO TI
* Data				: 22/09/2015
* Descrição			: Ponto de Entrada que permite a inclusão de botões na enchoice do histórico de Telemarketing.
*
* Parametros		: n/a
*
* Observacoes		: n/a
*/                                                                                
USER FUNCTION TMKCBPRO()  
	Local aButtons := {}	

	AAdd(aButtons ,{ "HISTORICO"	,	{|| U_HISCLI01(SubStr(M->ACF_FILIAL,1,2)+'   ',M->ACF_CLIENT,M->ACF_LOJA) }, 'Histórico','Histórico'})
	AAdd(aButtons ,{ "VALORES"		,	{|| U_AMBTOTCB() }, 'Totais','Totais'})
	
	If INCLUI
		AAdd(aButtons ,{ "IMPOSTOS"	,	{|| U_AMBLIMPI() }, 'Atualizar Títulos','Atualizar Títulos'})
	EndIf
RETURN(aButtons)

/*
* Funcao				: AMBTOTCB
* Autor				: DANIEL TORNISIELO - EXXEMPLO TI
* Data				: 22/09/2015
* Descrição			: Abre tela com os valores totais separado por títulos vencidos e titulos a vencer
*
* Parametros		: n/a
*
* Observacoes		: n/a
*/  
USER FUNCTION AMBTOTCB()
	Local nI := 0
	Local nValVen1 := 0
	Local nValVen2 := 0
	Local nQtdVen1 := 0
	Local nQtdVen2 := 0
	                   
	For nI := 1 To Len(aCols)
		If aCols[nI,07] >= date()
			nQtdVen2 += 1
			nValVen2 += aCols[nI,10]
		Else
			nQtdVen1 += 1
			nValVen1 += aCols[nI,10]
		EndIf
	Next nI
	
	If nValVen1 > 0 .Or. nValVen2 > 0 
		Aviso('Totais','TÍTULOS VENCIDOS' + Chr(13) + Chr(10) + 'Quantidade de Títulos: ' + AllTrim(str(nQtdVen1)) + Chr(13) + Chr(10) + 'Valor Total: ' + Alltrim(Transform(nValVen1 , "@e 999,999,999.99" )) + Chr(13) + Chr(10) + Chr(13) + Chr(10) + 'TÍTULOS A VENCER' + Chr(13) + Chr(10) + 'Quantidade de Títulos: ' + AllTrim(str(nQtdVen2)) + Chr(13) + Chr(10) + 'Valor Total: ' + Alltrim(Transform(nValVen2 , "@e 999,999,999.99" )),{'Ok'},3)
  	Else
  		Aviso('Totais','Nenhum título encontrado ou valores zerados.',{'Ok'},3)
  	EndIf
RETURN()

/*
* Funcao				: AMBLIMPI
* Autor				: DANIEL TORNISIELO - EXXEMPLO TI
* Data				: 24/09/2015
* Descrição			: Executa a limpeza do grid deixando somente o que é importante para o setor de cobrança trabalhar.
*
* Parametros		: n/a
*
* Observacoes		: n/a
*/  
USER FUNCTION AMBLIMPI()
	Local nI := 1
	Local aColsAux := aClone(aCols)
	Local nLinhas := Len(aColsAux)
	Local cTpMant := "NF/RA"
	                   
	while nI < nLinhas
		If aScan(aColsAux,{|x| !(AllTrim(x[4]) $ AllTrim(cTpMant)) }) > 0
			ADel(aColsAux,aScan(aColsAux,{|x| !(AllTrim(x[4]) $ AllTrim(cTpMant)) }))
			ASize(aColsAux,Len(aColsAux)-1)
		EndIf
		nI += 1
	EndDo
	
	aCols := aClone(aColsAux)
	
	For nI := 1 To Len(aCols)
		SE1->(dbSetOrder(1))
		If SE1->(dbSeek(aCols[nI,35] + aCols[nI,01] + aCols[nI,02] + aCols[nI,03] + aCols[nI,04]))
	   		aCols[nI,25] := AllTrim(aCols[nI,25]) + iif(!Empty(SE1->E1_NFELETR)," - NF: " + AllTrim(SE1->E1_NFELETR),"") + iif(!Empty(SE1->E1_CCC)," - C.Custo: " + AllTrim(SE1->E1_CCC),"") 
		EndIf
	Next nI
RETURN()
#INCLUDE "rwmake.ch"

/*/{Protheus.doc} MP_PRDJSON
(Ponto de entrada do Mercos para poder customizar os dados de envio de envio de produtos para o Mercos via Json.)
@type user function
@author Willian Wamser 
@since 26/11/2024
@version 1.0.1
/*/

User Function MP_PRDJSON
local aContas 	:= PARAMIXB[1]	// ARRY COM CONTAS
local cFilMp 	:= PARAMIXB[2]	// FILIAL ATIVA
local cCtaMp	:= PARAMIXB[3]  // CODIGO DA CONTA
local nz	 	:= PARAMIXB[4]	// POSIÇÃO DO ACONTAS
local aItem		:= PARAMIXB[5]	// Item
local cFilComp  := FWModeAccess("SB1",3)
local cFilEnt 	:= XFILIAL("SB1")
local cCatId	:= ""   
local cObserv	:= ""
local cNcm		:= ""    
local cUMedida	:= aItem[4]  
local cMultiplo := aItem[7]
local cJson
local cCodigo:=alltrim(aItem[9])
local cProdDesc:=alltrim(aItem[2])

	if SB1->(DBSETORDER(1),DBSEEK(cFilEnt+aItem[9]))
		cNcm	 	:= SB1->B1_GRTRIB            
		
		cObserv	 := "Codigo Barras: "+alltrim(SB1->B1_CODBAR) + CHR(13)+CHR(10)
		cObserv += "Resumo geral: " + AllTrim(SB5->B5_MERTEX) + CHR(13)+CHR(10)
    	cObserv += "Caracteristicas: " + AllTrim(SB5->B5_MERCAR) + CHR(13)+CHR(10)
    	cObserv += "Composicao: " + AllTrim(SB5->B5_MERCOM)
		
		cCodigo:=AllTrim(SB1->B1_COD)
		cProdDesc:=AllTrim(SB1->B1_DESC)
	
	endif

	if SB5->(DBSETORDER(1), DBSEEK(XFILIAL("SB5") + aItem[10]))
    
endif
	
	cJson := '{'
	cJson += '    "codigo": "'+cCodigo+'",'
	cJson += '    "nome": "'+cProdDesc+'",'
	cJson += '    "comissao": null,'
	cJson += '    "preco_tabela": '+cvaltochar(aItem[3])+','
	cJson += '    "preco_minimo": '+cvaltochar(aItem[3])+','
	cJson += '    "ipi": '+IIF(!EMPTY(aItem[8]),cvaltochar(aItem[8]),"null")+','
	cJson += '    "tipo_ipi": "P",'
	cJson += '    "st": null,'
	cJson += '    "grade_tamanhos": null,'
	cJson += '    "moeda": "0",'
	cJson += '    "unidade": "'+aItem[4]+'",'
	cJson += '    "observacoes": "'+cObserv+'", '
	cJson += '    "codigo_ncm": "' +aItem[6]+'",'
	cJson += '    "excluido": '+aItem[10]+','
	cJson += '    "ativo": '+aItem[13]+',' 
	cJson += '    "peso_bruto": '+cvaltochar(aItem[14])+',' 
	cJson += '    "comprimento": '+cvaltochar(aItem[15])+',' 
	cJson += '    "largura": '+cvaltochar(aItem[16])+',' 
	cJson += '    "altura": '+cvaltochar(aItem[17])+',' 
	cJson += '    "peso_dimensoes_unitario": '+IIF(aItem[19]=='S','true','false')+', '
	
	if aContas[nz,24] $ 'SC'
		cJson += '    "categoria_id":'+aItem[5]+','
	ENDIF
	
	cJson += '    "multiplo":'+ cvaltochar(aItem[7])
	cJson += '}'        

Return(cJson)

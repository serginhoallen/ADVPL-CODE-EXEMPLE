#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"

/*
#####################################################################################
## Função para buscar informações da Nota Fiscal, uso no CNAB ###
#####################################################################################
## Exemplo de uso : U_NFIBOL(1) - Retornará DOC+SERIE da tabela SF2 referente ao #
## titulo posicionado na SE1. #
#####################################################################################
## Parametro : Numerico (1-4) #
## 1 - retorna DOC+SERIE #
## 2 - retorna VALOR DA NOTA (C) 13 com zeros a esquerda #
## 3 - retorna gravadata(F2_EMISSAO) #
## 4 - retorna Chave NF - F2_CHVNFE #
#####################################################################################
*/ 
/*/{Protheus.doc} NFIBOL
Função para buscar informações da Nota Fiscal, uso no CNAB.
Exemplo de uso : U_NFIBOL(1) - Retornará DOC+SERIE da tabela SF2 referente ao titulo posicionado na SE1.
@type function
@version 1.0
@author leef.assis
@since 29/03/2022
@param nTipo, numeric,Numerico (1-4)
@return character, 1 - retorna DOC+SERIE, 2 - retorna VALOR DA NOTA (C) 13 com zeros a esquerda, 3 - retorna gravadata(F2_EMISSAO), 4 - retorna Chave NF - F2_CHVNFE
/*/
User function NFIBOL(nTipo)
Local cRetorno := ''
Local cProcura := xFilial("SE1")+SE1->E1_NUM+SE1->E1_PREFIXO+SE1->E1_CLIENTE+SE1->E1_LOJA
//Conout("NA SE1 Recno "+cvaltochar(SE1->(Recno())))
//conout("Variavel de Procura = |"+cProcura+ '|' )
// Alert("NA SE1 - Douglas !"+ CRLF + "No titulo/PRefixo/parcela" +SE1->E1_NUM+"/"+SE1->E1_PREFIXO+"/"+SE1->E1_PARCELA )
if nTipo == 1
   cRetorno       := Posicione("SF2",1,cProcura,"F2_DOC") + Posicione("SF2",1,cProcura,"F2_SERIE")
elseif nTipo == 2
   cRetorno       := strzero(round(int(Posicione("SF2",1,cProcura,"F2_VALFAT")* 100),2),13)
elseif nTipo == 3
   cRetorno       := gravaData(Posicione("SF2",1,cProcura,"F2_EMISSAO"),.F.,5)
elseif nTipo == 4
   cRetorno       := Posicione("SF2",1,cProcura,"F2_CHVNFE")
endif
//Conout("NA SE1 Recno "+cvaltochar(SE1->(Recno())) + CRLF + "TIPO=" + cvaltochar(nTipo)+ CRLF + " Com conteudo " + cvaltochar(cRetorno))
//Alert("Retorno:  "+CRLF+cvaltochar(cRetorno))
Return(cRetorno)

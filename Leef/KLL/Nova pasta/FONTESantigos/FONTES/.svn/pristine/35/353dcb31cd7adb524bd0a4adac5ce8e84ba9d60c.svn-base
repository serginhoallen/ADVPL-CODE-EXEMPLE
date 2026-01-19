#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MT089CD
Função de Validação TES INTELIGENTE

@type function
@author Rafael Scheibler
@since 20/05/2020
@version P12.1.25

@return null
/*/

User Function MT089CD()

Local bCond    := PARAMIXB[1] //Condicao que avalia os campos do SFM
Local bSort    := PARAMIXB[2] //Forma de ordenacao do array onde o 1o elemento sera utilizado. Esse array inicialmente possui 9 posicoes
Local bIRWhile := PARAMIXB[3] //Regra de selecao dos registros do SFM
Local bAddTes  := PARAMIXB[4] //Conteudo a ser acrescentado no array
Local cTabela  := PARAMIXB[5] //Tabela que esta sendo tratada
Local cTpOper  := PARAMIXB[6] //Tipo de Operação

Return({bCond,bSort,bIRWhile,bAddTes,cTpOper})

#Include 'Protheus.ch'

/*
Ponto de Entrada
Descrição:
O ponto de entrada MT094LBF permite que seja considerada a Filial na rotina de Liberação de Documentos.

Localização:
A chamada do Ponto de Entrada MT094CPC ocorre ao acionar o botão "Aprovar", na rotina Liberação de Documentos (MATA094).

Programa Fonte: MATA094.prw
Função: MATA094 - Liberação de Documentos
*/

User Function MT094LBF()
Local lRet := .F. //Não filtrar por filial
Return lRet
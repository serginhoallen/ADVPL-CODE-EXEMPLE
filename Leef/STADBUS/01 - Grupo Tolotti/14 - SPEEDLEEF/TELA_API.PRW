#include "protheus.ch"
#include 'totvs.ch'
#INCLUDE 'RWMAKE.CH'
// ##################################################################################
// LEEF TECNOLOGIA - SPEED LEEF                                                    ##
// ------------------------------------------------------------------------------- ##
// Referencia: TELA_API.PRW                                                         ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Nenhum                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | DANIEL ASSIS                                      ##
// Data......: 13/01/2021                                                          ##
// Objetivo..: Tela de Manutenção empresa da API                                   ##
//           :                                                                     ##
// ##################################################################################

User Function ZSLWIN
	Local cAlias  := "YA0"
	Local cTitulo := "Empresa API"
 	Local aRotAdic :={} 
 	Local bPre := {||MsgAlert('Chamada antes da função')}
 	Local bOK  := {||MsgAlert('Chamada ao clicar em OK'), .T.}
 	Local bTTS  := {||MsgAlert('Chamada durante transacao')}
 	Local bNoTTS  := {||MsgAlert('Chamada após transacao')}    
 	Local aButtons := {}//adiciona botões na tela de inclusão, alteração, visualização e exclusao
 	aadd(aButtons,{ "PRODUTO", {|| MsgAlert("Teste")}, "Teste", "Botão Teste" }  ) //adiciona chamada no aRotina
 	aadd(aRotAdic,{ "Botao TESTE ","ALERT('TESTE DE PRODUTO')", 0 , 6 })
    AxCadastro(cAlias, cTitulo, '', 'LFAPI_GA()',aRotAdic ) 
Return

Static Function LFAPI_GA  // Função de confirmãção na Gravação e Alualização
	Local lRet := .F.
	Local cMsg := ""
	If INCLUI
		cMsg := "Confirma a inclusão do registro ?"
	Else
		cMsg := "Confirma a alteração do registro ?"
	EndIf
	lRet := MsgBox(cMsg, "Confirmação", "YESNO")
Return lRet

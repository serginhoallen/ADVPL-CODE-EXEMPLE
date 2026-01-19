#INCLUDE 'protheus.ch'
#INCLUDE 'parmtype.ch'
#INCLUDE "TOPCONN.CH"
#INCLUDE "TOTVS.CH"
#include "restful.ch"
#INCLUDE "TBICONN.CH"

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: ConsultaApi.PRW                                                           ##
// Tipo......: (X) Classe  ( ) Gatilho  ( ) Ponto de Entrada  	                    ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight   						##
// Data......: 21/05/2021                                                           ##
// Objetivo..: Faz a consulta do extrato bancário do Votorantim                     ##
// 																				    ##
// ###################################################################################

User Function CorrigeCep() // BaixasVotorantim

    Local aHeadOut    := {'Content-Type: application/x-www-form-urlencoded'}            // Recebe o tipo de conteúdo
    Local cBody       := ''                                                             // Seta o body da requisição 
    Local cUrl        := 'http://viacep.com.br/ws/RS/PORTO ALEGRE/MONTE FLOR/json/'     // Seta a url da requisição
    Local cPostRet    := ''                                                             // Retorno do post
    Local cMsgDet     := ''                                                             // Recebe detalhamento para log
    Local nTimeOut    := 120                                                            // Tempo de espera 
    Local cRetorno    := ""
    Local oJson                                                                         // Recebe o retorno da API

    // Prepara o ambiente para execução
    PREPARE ENVIRONMENT EMPRESA "01" FILIAL "0101  " MODULO "FIN" TABLES "SE1","SE5","SA1","SA2","SZ0","SA6" // Inicializa o sistema

    // Loop buscando os clientes da base de dados
        // Guardar as informações desses clientes: A1_EST, A1_MUN, A1_END // Procurar como fazer uma busca do banco de dados Protheus
        // Ex: de Query: 'SELECT * FROM SA1990 '
        // Montar a URL (String cUrl) de busca: cUrl + UF + CIDADE + ENDEREÇO + '/Json/'
        // Colocar a função do HttpGet para receber o CEP
        // Salvar a informação do CEP em uma variável

    cPostRet := HttpGet(cUrl, '', nTimeOut,aHeadOut  ,'' )

    If FWJsonDeserialize(cPostRet,@oJson)
        cRetorno := oJson[1]:CEP// recebe o retorno
    Else 
        cMsgDet := "Nao foi possivel deserializar o retorno com o Token"
    EndIf 

    RESET ENVIRONMENT   

Return(cRetorno)

/*
User Function FBSA101()
Local cQuery := "SELECT * FROM SA1990 "
TcQuery cQuery New Alias "QRY"
 
dbSelectArea("QRY")
While !QRY->(EOF()) //Enquando não for fim de arquivo
       Conout(QRY->A1_EST + "/" + QRY->A1_LOJA + " - " + QRY->A1_NOME) //Imprime resultado no log
       //montar a url
       //usar o comando do httpGet
       QRY->(dbSkip()) //Anda 1 registro pra frente
EndDo
 
QRY->(dbCloseArea()) //Fecha a área de trabalho
 
Return Nil
*/

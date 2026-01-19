#Include 'Protheus.ch'
#INCLUDE "TBICONN.CH"
#Include "TopConn.ch"

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: RetApp10.PRW                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight                   		##
// Data......: 15/10/2020                                                           ##
// Objetivo..: Fonte responsavel por devolver as informaçoes para a API             ## 
// 																					##
// ###################################################################################

User Function RetApp()
    
    Local oBuscar  := Nil // Monta um array contendo os títulos a serem enviados
    Local oJson    := Nil // Monta o Json que será enviado
    Local oRetorno := Nil // Recebe o Json montado, conecta no App e envia

    ConOut("RETAPP - INICIO")

    PREPARE ENVIRONMENT EMPRESA "01" FILIAL "0101 " // Inicia o ambiente

    oBuscar := RetApp20():New()  // Busca Despesas Pagas - RetApp20
    oBuscar:Buscar()

    If Len(oBuscar:aDespesas) > 0
        For nI := 1 to Len(oBuscar:aDespesas)
            oJson := RetApp30():New()        // Montar Json com as despesas para enviar - RetApp30
            oJson:MontaJson(oBuscar) 

            oRetorno := RetApp40():New()     // Conectar e enviar o json - RetApp40 
            oRetorno:Enviar(oJson,oBuscar) 
        Next nI
    Else 
        ConOut("RETAPP - Nenhuma despesa para enviar")
    EndIf 

    RESET ENVIRONMENT // Fecha o ambiente
    ConOut("RETAPP - FIM")
return

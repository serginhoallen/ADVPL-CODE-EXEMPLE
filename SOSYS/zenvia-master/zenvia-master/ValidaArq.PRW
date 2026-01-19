#include 'protheus.ch'
#include 'parmtype.ch'
#include "TOPCONN.CH"
#INCLUDE "TOTVS.CH"

// #######################################################################################
// ------------------------------------------------------------------------------------ ##
// Fonte: ValidaArq.PRW                                                                 ##
// Tipo......: (X) Classe  ( ) Gatilho  ( ) Ponto de Entrada     	                    ##
// ------------------------------------------------------------------------------------ ##
// Autor.....: Guilherme Barrios - Sosys Business Insight       					    ##
// Data......: 12/03/2021                                                               ##
// Objetivo..: Valida a existência de um arquivos em um Array							##
//                                                                                      ##
// #######################################################################################

Class ValidaArquivos 

    Data aDados AS ARRAY   // Contém o nome dos arquivos com a extensão 
    Data aErros AS ARRAY   // Devolve os arquivos não encontrados
    Data cDir   AS STRING  // Diretório que será procurado

    Method new() CONSTRUCTOR
	Method Validacao()

EndClass

Method new(cDir,aDados) Class ValidaArquivos
    
    ::aDados := aDados
    ::aErros := {}
    ::cDir   := cDir
Return Self

Method Validacao() Class ValidaArquivos

    Local nI := 0 // Contador

    For nI := 1 to Len(::aDados)
        If !File(::cDir+::aDados[nI][1])
            ConOut('ARQUIVO '+ ::aDados[nI][1] + ' NAO ENCONTRADO')
        EndIf 
    Next nI 

Return


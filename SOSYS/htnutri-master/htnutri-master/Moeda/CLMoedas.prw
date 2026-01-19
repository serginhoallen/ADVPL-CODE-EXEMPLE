#include 'totvs.ch'
#include 'protheus.ch'
#include 'parmtype.ch'
#include "TOPCONN.CH"

// #########################################################################################
// -------------------------------------------------------------------------------------- ##
// Fonte: CLMoedas.PRW                                                                    ##
// Tipo......: (X) Classe  ( ) Gatilho  ( ) Ponto de Entrada     	                      ##
// -------------------------------------------------------------------------------------- ##
// Autor.....: Bruno Sperb & Guilherme Barrios - Sosys Business Insight       		      ##
// Data......: 03/11/2020                                                                 ##
// Objetivo..: Atualiza a tabela de cadastro de moedas validando os últimos 7 dias        ##
//                                                                                        ##
// #########################################################################################
// validar os últimos 7 dias
Class Moedas 

    Data cMoeda     
    Data nValor 
    Data dData 

    Method new()
    Method Cria()
    Method Inclui()

EndClass 

method new () class Moedas
    ::cMoeda := ' '
    ::nValor := 0 
    ::dData  := dDatabase 
return Self

Method Cria() class Moedas

    Local cCampo := 'M2_MOEDA'

    if  ! ::cMoeda $'1#2#3#4#5#6#7'
        conout('Moeda Invalida processo encerrado ')
        return
    endif
    cCampo += ::cMoeda
    
    DbSelectArea("SM2") // Altera o Status da despesa
	DbSetOrder(1) 
    if DbSeek( DtoS(Self:dData) )  //03/08/2009
        if SM2->&cCampo == 0
            SM2->(RecLock('SM2',.F.))
                SM2->&cCampo := ::nValor
            SM2->(MsUnlock())
        else
            conout('Moeda nao atualizada pois ja havia valor registrado '+dtoc( Date() ))
        endif 
    else
        ::inclui()
    endif 
return

method inclui () class Moedas

    SM2->(RecLock('SM2',.T.))
        SM2->M2_DATA    := ::dData 
        SM2->M2_MOEDA1  := 0
        SM2->M2_MOEDA2  := 0
        SM2->M2_MOEDA3  := 0
        SM2->M2_MOEDA4  := 0
        SM2->M2_MOEDA5  := 0
        SM2->M2_INFORM  :=' '
        SM2->M2_TXMOED2 := 0
        SM2->M2_TXMOED3 := 0
        SM2->M2_TXMOED4 := 0
        SM2->M2_TXMOED5 := 0
        SM2->M2_MSEXP   :=' '
    SM2->(MsUnlock())
    ::Cria()
return

#include "Protheus.ch"
#include "RwMake.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"

user function mt094end
   Local cC7Num   := PARAMIXB[1]  // Número do Documento
   Local doctipo  := PARAMIXB[2]  // Tipo do documento (PC, NF, SA, IP, AE)
   Local docoper  := PARAMIXB[3]  // Operação a ser executada (1-Aprovar, 2-Estornar, 3-Aprovar pelo Superior, 4-Transferir para Superior, 5-Rejeitar, 6-Bloquear)
   Local cC7Filial:= PARAMIXB[4]  // Filial do documento
   local lrejeit  := .f.
   local cCrUser  := SCR->CR_USER
   local cCrNivel := SCR->CR_NIVEL
   local cCrGrupo := SCR->CR_GRUPO
   local cOrigem  := "MT094"
   // a primeira coisa é saber se rejeitou ou aprovou
   lrejeit:=(docoper>4)
   //
   u_trataret(lRejeit, cC7Filial, cC7Num, CCrUser, cCrNivel, cCrGrupo, cOrigem)
return .t.
//******************************************************************

#include 'Protheus.ch'
#include 'RwMake.ch'
#INCLUDE "TOTVS.CH"
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'TBICONN.CH'

User Function WfSolRp2( oProcess ) // Processo de retorno
   Local cC7Num   := ""
   Local cCrNivel := ""
   Local cCrUser  := ""
   local nFLAG
   Local lRejeit  :=.f.
   local cC7Filial:=""
   local cCrGrupo :=""
   //
   oProcess:oHTML:RetByName("PC_EMP")
   cC7Num   := alltrim(oProcess:oHTML:RetByName("PC_NUM"))
   cCrNivel := alltrim(oProcess:oHTML:RetByName("PC_NIVEL"))
   cC7Filial:= alltrim(oProcess:oHTML:RetByName("PC_FILIAL"))
   cCrUser  := alltrim(oProcess:oHTML:RetByName("PC_CODAPR"))
   varvar :=oProcess:oHTML:RetByName("PC_FLAG")
   if valtype(varvar)=="C" // machado 06/03/20
      nFLAG:= val(varvar)
   else
      nFlag:=varvar
   endif
   //
   lRejeit:=(nFlag==0)
   dbselectarea("SC7")
   dbsetorder(1)
   dbseek(cC7Filial+cC7Num)
   dbSelectArea("SCR")
   dbsetorder(1)
   dbseek(cC7Filial+"PC"+cC7Num)
   cCrGrupo:=scr->cr_grupo
   //
   u_trataret(lRejeit, cC7Filial, cC7Num, CCrUser, cCrNivel, cCrGrupo)
   //
Return
//**********************************************************
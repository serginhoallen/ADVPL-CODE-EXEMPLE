#include "Protheus.ch"
#include "TopConn.ch"

user function b9bkbj
   // leef - machado - ch 62643 - 08/10/22
   local cUsuOk:="000308/000264"  // leonardo/machado leef
   local dIni:=ctod("31/12/2021")
   local cqry:=""
   local cfilsb9:=xfilial("SB9")
   local cfilsbk:=xfilial("SBK")
   local cfilsbj:=xfilial("SBJ")
   //
   if !retcodusr()$cUsuOk
      alert("Esta Rotina so pode ser executada por Lenoardo ou Machado Leef")
      RETURN
   endif   
   if !MsgNoYes("Esta rotina Zera BK e BJ quando B9=0, Continuar ?", "Sincronizacao B9-BK-BJ")
      return
   endif
   conout(replicate("*",80))
   conout(cFilSB9)
   conout(replicate("*",80))
   //---------------------------------------------
   cqry:="UPDATE "+retsqlname("SBK")+" SET BK_NUM=BK_QINI WHERE BK_NUM=0 AND BK_DATA>'"+dtos(dini)+"' AND BK_FILIAL='"+cfilsbk+"'"
   conout(cqry)
   nStatus:=TCSQLExec(cqry)
   If (nStatus < 0)
   	conout("TCSQLError() Backup BK " + TCSQLError())
      alert("TCSQLError() Backup BK " + TCSQLError())
      return
	Else
      conout("backup da SBK feito")
      if !MsgNoYes("Continua ?", "backup da SBK feito")
         return
      endif
   endif   
   //---------------------------------------------
   cqry:="UPDATE "+retsqlname("SBK")+" SET BK_QINI=0 "
   cqry+=" FROM "+retsqlname("SBK")+" BK"
   cqry+=" INNER JOIN "+RETSQLNAME("SB9")+" B9 ON (BK_FILIAL=B9_FILIAL AND BK_COD=B9_COD AND BK_LOCAL=B9_LOCAL AND BK_DATA=B9_DATA AND B9_QINI=0 AND B9.D_E_L_E_T_<>'*')"
   cqry+=" WHERE BK_DATA>'"+DTOS(DINI)+"'"
   cqry+=" AND BK.D_E_L_E_T_<>'*'"
   cqry+=" AND BK_FILIAL='"+cfilsbk+"'"
   conout(cqry)
   nStatus:=TCSQLExec(cqry)
   If (nStatus < 0)
   	conout("TCSQLError() Ajuste BK " + TCSQLError())
      alert("TCSQLError() Ajuste BK " + TCSQLError())
      return
	Else
      conout("SBK Ajustada")
      if !MsgNoYes("Continua ?", "SBK Ajustada")
         return
      endif
   endif   
   //---------------------------------------------
   //---------------------------------------------
   //---------------------------------------------
   cqry:="UPDATE "+retsqlname("SBJ")+" SET BJ_NUM=BJ_QINI WHERE BJ_NUM=0 AND BJ_DATA>'"+dtos(dini)+"' AND BJ_FILIAL='"+cfilsbj+"'"
   conout(cqry)
   nStatus:=TCSQLExec(cqry)
   If (nStatus < 0)
   	conout("TCSQLError() Backup BJ " + TCSQLError())
      alert("TCSQLError() Backup BJ " + TCSQLError())
      return
	Else
      conout("backup da SBJ feito")
      if !MsgNoYes("Continua ?", "backup da SBJ feito")
         return
      endif
   endif   
   //---------------------------------------------
   cqry:="UPDATE "+retsqlname("SBJ")+" SET BJ_QINI=0 "
   cqry+=" FROM "+retsqlname("SBJ")+" BJ"
   cqry+=" INNER JOIN "+RETSQLNAME("SB9")+" B9 ON (BJ_FILIAL=B9_FILIAL AND BJ_COD=B9_COD AND BJ_LOCAL=B9_LOCAL AND BJ_DATA=B9_DATA AND B9_QINI=0 AND B9.D_E_L_E_T_<>'*')"
   cqry+=" WHERE BJ_DATA>'"+DTOS(DINI)+"'"
   cqry+=" AND BJ.D_E_L_E_T_<>'*'"
   cqry+=" AND BJ_FILIAL='"+cfilsbj+"'"
   conout(cqry)
   nStatus:=TCSQLExec(cqry)
   If (nStatus < 0)
   	conout("TCSQLError() Ajuste BJ " + TCSQLError())
      alert("TCSQLError() Ajuste BJ " + TCSQLError())
      return
	Else
      conout("SBJ Ajustada")
      if !MsgNoYes("Continua ?", "SBJ Ajustada")
         return
      endif
   endif   
   //---------------------------------------------
   alert("Fim do Processo")
   CONOUT("Fim do Processo")
   conout(replicate("*",80))
return

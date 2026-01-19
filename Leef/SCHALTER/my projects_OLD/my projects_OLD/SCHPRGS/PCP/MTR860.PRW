#include "protheus.ch"
#INCLUDE "topconn.ch"

// função para relatorio MATR860
// Chamado 54738 - Leef - Machado
//-------------------------------------

User function MTR860(pOp, pSa)
   local cRet:=""
   local mtrarea:=getarea()
   local cquery:="SELECT CP_OBS FROM "+retsqlname("SCP")
   cquery+= " WHERE CP_OP='"+pOp+"' AND CP_NUM='"+pSa+"' AND D_E_L_E_T_=' '"
   TCQuery cQuery ALIAS "MTRX" NEW
   DBGOTOP()
   if !eof()
      cret:=mtrx->CP_OBS
   Endif
   dbclosearea()   
   restarea(mtrarea)
Return cRet

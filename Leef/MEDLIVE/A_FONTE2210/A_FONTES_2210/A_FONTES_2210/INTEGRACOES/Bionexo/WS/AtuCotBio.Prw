#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

user function AtuCotBio(aParam)
   local cqry   :=""
   local cFilSZ7:=""
   local cFilSZ8:=""
   local nInicio:=seconds()
   Local cLock  :=""
   u_lfconout("INICIO Atualizacao Cotacoes BIONEXO")
   IF Valtype(aParam) == "A"
      u_lfconout("Empresa/Filial "+aParam[1]+aParam[2])
      cLock:= "ATUBIO"+alltrim(aParam[1])+alltrim(aParam[2])
      If !LockByName(cLock,.F.,.F.)  // machado 16/07/23	
         u_lfconout("Atualizacao de cotacoes ja em uso-Processo interrompido para "+aParam[1]+aParam[2]+" ->RETURN")
	     return .t.
	  endif
      RpcSetType(3)
      RpcSetEnv(aParam[1],aParam[2],,,"FAT")
      Set(_SET_DATEFORMAT, 'dd/mm/yyyy')
   endif
   cFilSZ7:=xFilial("SZ7")
   cFilSZ8:=xFilial("SZ8")
   cVenc1:=u_TSDTVEN(DATE(), TIME(), 0)
   cVenc2:=u_TSDTVEN(DATE(), TIME(), -30)
   cqry:="SELECT Z7_CODBION FROM "+retsqlname("SZ7")+" Z7"
   cqry+=" WHERE Z7_PRTINT='BIO'"
   cqry+=" AND Z7_FILIAL='"+cFilSZ7+"'"
   cqry+=" AND Z7_TSVENC>='"+cVenc1+"' AND Z7_TSVENC<='"+cVenc2+"'"
   cqry+=" AND Z7.D_E_L_E_T_<>'*'"
   cqry+=" ORDER BY Z7_TSVENC, Z7_CODBION"
   U_LFCONOUT(CQRY)
   tcquery cqry new alias "QSZ7"
   dbselectarea("QSZ7")
   dbgotop()
   do while !eof()
      U_FB102WS(nil,qsz7->z7_codbion)
      dbselectarea("QSZ7")
      dbskip()
   enddo
   dbselectarea("QSZ7")
   dbclosearea()
   u_lfconout("FIM Atualizacao Cotacoes BIONEXO - tempo de processamento "+str(seconds()-ninicio,9,0)+" segundos")
return

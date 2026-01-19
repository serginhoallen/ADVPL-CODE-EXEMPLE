user function ChkExec
   // Leef - Machado - 58096 - 24/12/21
   // Valida se usuário pode acessar esta Empresa/Filial
   local cId   :=RetCodUsr()
   local UsuOk :=alltrim(getmv("LF_INATOK"))  // usuarios que podem acessar filial restritas
   local FilBlq:=alltrim(getmv("LF_INATFL"))  // filiais restritas
   local lRet  :=.t.
   if cFilAnt$FilBlq
      lret:=(cId$UsuOk)
   ENDIF   
   if !lRet
      msgalert("Usuario Sem Acesso a Empresa/Filial"+chr(13)+chr(10)+"Verifique os Parametros LF_INATOK e LF_INATFL","Filial "+cFilAnt+" Usuario "+cId)
   ENDIF   
return lRet



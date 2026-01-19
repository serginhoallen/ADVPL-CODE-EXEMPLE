//{IX} ================================================================================
//{IX} 000008 = user function CN121ENC
//{IX} ================================================================================
#INCLUDE 'PROTHEUS.CH'
// Antigo CN120ENMED Executado após o encerramento da medição EM QUE PONTO: Após o processamento do encerramento leef machado 05/09/21
// utilizado para popular o campo CND_EMPNUM com pmsonum(CND_EMPENH)
// Substituido por CN121ENC em 22/02/2022 - Leef - Machado.
user function CN121ENC
   LOCAL cn120area:=getarea()
   local cndempnum:=""
   cndempnum:=u_pmsonum(cnd->cnd_empenh)
   dbselectarea("CND")
   reclock("CND",.f.)
   cnd->cnd_empnum:=cndempnum
   msunlock()
   restarea(cn120area)
return .t.

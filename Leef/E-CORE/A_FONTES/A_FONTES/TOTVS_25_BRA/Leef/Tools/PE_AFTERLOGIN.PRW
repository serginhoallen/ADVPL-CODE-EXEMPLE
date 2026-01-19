#include "protheus.ch"
User Function AfterLogin()
local lUsrLeef := ('leef'$lower(PswChave(RetCodUsr()))) 
if (lUsrLeef)
   SetKey(K_SH_F8, {|| u_FntCst()})
endif
Return

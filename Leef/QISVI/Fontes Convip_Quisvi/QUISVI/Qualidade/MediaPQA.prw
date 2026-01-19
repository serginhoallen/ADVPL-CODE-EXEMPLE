#include "PROTHEUS.CH"
// SOSYS

User Function MediaPQA(nVal)

nMedia := 0

if INCLUI

   nMedia := iif(M->ZP2_VALMIN <> nil,M->ZP2_VALMIN,0)
   if M->ZP2_VALMAX >  0
      nMedia := (M->ZP2_VALMIN + M->ZP2_VALNOR + M->ZP2_VALMAX)/3
   elseif M->ZP2_VALNOR > 0
	  nMedia := (M->ZP2_VALMIN + M->ZP2_VALNOR)/2
   endif
                                                                          
   if M->ZP2_PARAM == "000006"
	  ndif := nMedia - int(nMedia)
	  if ndif < .25
	     nMedia := int(nMedia)
	  elseif ndif > .24 .and. ndif < .75
	     nMedia := int(nMedia) + .5
	  elseif ndif > .74
	     nMedia := int(nMedia) + 1
	  endif
   endif	
   
endif

Return(nMedia)	
	
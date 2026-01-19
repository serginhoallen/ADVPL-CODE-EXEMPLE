

USER FUNCTION VLD_PI()   
// Função que valida o produto do tipo PI. 
Local lRet := .F.
if "MATA121"$FUNNAME()
 if UPPER(LEFT(SB1->B1_COD,2))<>"BN" 
  IF SB1->B1_TIPO == "PI"
    ALERT("Produto tem tipo PI, favor revisar. Chamada feita da rotina "+FunName())  
  else
    lRet := .T.  
  ENDIF
 else
  lRet := .T.
 endif  
else 
  lRet := .T.
endif
return(lRet)

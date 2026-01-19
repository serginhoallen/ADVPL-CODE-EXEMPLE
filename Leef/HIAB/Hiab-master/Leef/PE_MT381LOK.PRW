User Function MT381LOK()
   
   Local cAlter := PARAMIXB[2]
   Local lRet := .T.//Validações do cliente
   
   If cAlter == .T.
      If acols[n,len(acols[1])] == .T.   
         Alert("Não é permitido deletar o registro.")
         lRet :=.F.
      endif
   Endif 

Return lRet 

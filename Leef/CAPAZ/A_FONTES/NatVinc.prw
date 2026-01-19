User Function NatVinc
   Local cVldAlt:=".T."
   Local cVldExc:=".T."
   Private cString:="SZZ"
   dbselectarea("SZZ")
   dbsetorder(1)
   AxCadastro(cString,"Naturezas Gerenciais",cVldExc,cVldAlt)
Return
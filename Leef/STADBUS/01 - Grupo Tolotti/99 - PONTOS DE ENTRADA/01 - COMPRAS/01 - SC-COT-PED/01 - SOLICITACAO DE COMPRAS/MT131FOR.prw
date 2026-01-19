#Include "Rwmake.ch" 
#Include "Protheus.ch" 
#Include "Topconn.ch" 

User Function MT131FOR()
   Local aFornec := PARAMIXB[1] 
   local x       := 0
   local cFilZC1 := xFilial("ZC1")
   local aRet    := {}
   // permite alterar os fornecedores envolvidos no processo de cotação.
   // aFornec[1,1] - Codigo FornecedoR
   // aFornec[1,2] - Loja Fornecedor
   // aFornec[1,3] - Criterio
   // aFornec[1,4] - Alias
   // aFornec[1,5] - Recno (Alias) 
   For x := 1 to len(aFornec)
      dbSelectArea("ZC1")
      dbSetOrder(1)  // filial+codfor+lojfor+filate+ccate+local
      DbSeek(cFilZC1+aFornec[x,1]+aFornec[x,2])
	  If !Eof()
	     aadd(aRet,aFornec[x])
	  EndIf
   next x
Return (aRet)
 
User Function MTA010MNU()
    AAdd(aRotina, {"# Produto X Fornecedor(SA5)", "U_LFCl061", 0, 2, 0, NIL})
    aadd(aRotina,{'Preview DANFE','u_DfePrw()',0,2,0,NIL})
Return (NIL)

User Function LFCl061
SetFunName("MATA061")
MATA061()
SetFunName("MATA010")
Return

#Include "Protheus.ch"

User Function MT681BUT()

Local cOrdPro:= alltrim(H6_OP)
Local cProd  := alltrim(H6_PRODUTO)


Local aButtons :=  { { 'BITMAP', { || U_RMATA681() }, OemtoAnsi('Apontar Operações') } }


Return (aButtons)

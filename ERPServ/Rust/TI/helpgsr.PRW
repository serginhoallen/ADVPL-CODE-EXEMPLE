#include "protheus.ch"
User Function XCadGEN()

local xtab     := " "
Local cAlias   := "RG2" 
Local cTitulo  := "Cadastro Generico" 
Local cVldExc  := ".T." 
Local cVldAlt  := ".T."             

//@ 20,20 say "Qual a tabela ?"
//@ 20,54 get xtab picture "XXX" 

//cAlias = xtab

dbSelectArea(cAlias)
dbSetOrder(1) 
AxCadastro(cAlias,cTitulo,cVldExc,cVldAlt) 
Return
